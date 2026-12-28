import { useCallback, useEffect, useRef, useState } from 'react'
import { isBloomoraNativeApp } from '@/lib/nativePlatform'
import { registerNativeFcmPush } from '@/lib/push/bloomoraPush'
import {
  ensureNativeNotificationsReady,
  getNativePermissionStatus,
  NATIVE_NOTIFICATIONS_PANEL_EVENT,
  nativePermissionsIncomplete,
  openAutoStartSettings,
  openBatteryOptimizationSettings,
  openExactAlarmSettings,
  openFullScreenIntentSettings,
  openNativeAppSettings,
  openOverlaySettings,
  refreshNativeNotificationsAfterResume,
  rescheduleAllNativeGroups,
  scheduleNativeTestNotification,
  type NativePermissionStatus,
} from '@/lib/push/nativeNotifications'

const SHEET_SHOWN_KEY = 'bloomora:permissions-sheet-shown'
const HINT_DISMISS_KEY = 'bloomora:permissions-hint-dismissed'
const AUTOSTART_CONFIGURED_KEY = 'bloomora:autostart-configured'

type StepId =
  | 'notifications'
  | 'exact'
  | 'fullScreen'
  | 'overlay'
  | 'battery'

type StepDef = {
  id: StepId
  title: string
  why: string
  note?: string
  ok: (s: NativePermissionStatus) => boolean
}

const STEPS: StepDef[] = [
  {
    id: 'notifications',
    title: 'Notificaciones',
    why: 'Avisos a la hora justa.',
    ok: (s) => s.notifications,
  },
  {
    id: 'exact',
    title: 'Alarmas exactas',
    why: 'Llegan en el minuto exacto.',
    ok: (s) => s.exactAlarms,
  },
  {
    id: 'fullScreen',
    title: 'Pantalla completa',
    why: 'Cubre la pantalla bloqueada.',
    ok: (s) => s.fullScreenIntent,
  },
  {
    id: 'overlay',
    title: 'Mostrar sobre otras apps',
    why: 'Se abre aunque Bloomora esté cerrada.',
    note: 'Si el interruptor sale gris, toca «Permitir ajustes restringidos» y vuelve a activarlo.',
    ok: (s) => s.overlay,
  },
  {
    id: 'battery',
    title: 'Batería sin restricción',
    why: 'Evita que el sistema borre las alarmas.',
    note: 'En Infinix o Tecno: activa también Inicio automático y pon el candado a Bloomora en Recientes.',
    ok: (s) => s.battery,
  },
]

function StepIcon({ id }: { id: StepId | 'autostart' }) {
  const paths: Record<StepId | 'autostart', string> = {
    notifications: 'M6 8a6 6 0 0 1 12 0c0 7 3 9 3 9H3s3-2 3-9ZM10 21a2 2 0 0 0 4 0',
    exact: 'M12 21a9 9 0 1 0 0-18 9 9 0 0 0 0 18ZM12 7v5l3 2',
    fullScreen: 'M8 3H5a2 2 0 0 0-2 2v3M16 3h3a2 2 0 0 1 2 2v3M8 21H5a2 2 0 0 1-2-2v-3M16 21h3a2 2 0 0 0 2-2v-3',
    overlay: 'M12 3 4 9v12h16V9l-8-6ZM9 21V12h6v9',
    battery: 'M10 3h4M7 6h10a2 2 0 0 1 2 2v11a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2Z',
    autostart: 'M13 2 4 14h7l-1 8 9-12h-7l1-8Z',
  }
  return (
    <svg viewBox="0 0 24 24" className="size-[1.125rem] shrink-0 text-[color:var(--bloomora-accent)]" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" aria-hidden>
      <path d={paths[id]} />
    </svg>
  )
}

function CloseIcon() {
  return (
    <svg viewBox="0 0 24 24" className="size-4" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" aria-hidden>
      <path d="M6 6l12 12M18 6 6 18" />
    </svg>
  )
}

function firstMissingStep(status: NativePermissionStatus): StepId | null {
  for (const step of STEPS) {
    if (!step.ok(status)) return step.id
  }
  return null
}

/**
 * En APK: hoja de bienvenida con todos los permisos de alarma en un solo flujo,
 * panel manual desde Perfil → Notificaciones, y aviso si luego faltan permisos.
 */
export function NativeNotificationsHost() {
  const asked = useRef(false)
  const guidingRef = useRef(false)
  const lastGuidedStep = useRef<StepId | null>(null)
  const [sheetOpen, setSheetOpen] = useState(false)
  const [hintOpen, setHintOpen] = useState(false)
  const [status, setStatus] = useState<NativePermissionStatus | null>(null)
  const [activating, setActivating] = useState(false)
  const [testHint, setTestHint] = useState<string | null>(null)
  const [autoStartConfigured, setAutoStartConfigured] = useState(() => {
    try {
      return localStorage.getItem(AUTOSTART_CONFIGURED_KEY) === '1'
    } catch {
      return false
    }
  })

  const refreshStatus = useCallback(async () => {
    const next = await getNativePermissionStatus()
    setStatus(next)
    return next
  }, [])

  const refreshAfterResume = useCallback(async () => {
    const next = await refreshNativeNotificationsAfterResume()
    setStatus(next)
    return next
  }, [])

  const markSheetShown = () => {
    try {
      localStorage.setItem(SHEET_SHOWN_KEY, '1')
    } catch {
      /* ignore */
    }
  }

  const runStep = async (id: StepId) => {
    if (id === 'notifications') {
      await ensureNativeNotificationsReady()
      const next = await refreshStatus()
      if (next.notifications) void registerNativeFcmPush()
      else await openNativeAppSettings()
      return
    }
    if (id === 'exact') await openExactAlarmSettings()
    else if (id === 'fullScreen') await openFullScreenIntentSettings()
    else if (id === 'overlay') await openOverlaySettings()
    else await openBatteryOptimizationSettings()
  }

  const continueGuided = async (next: NativePermissionStatus) => {
    const missing = firstMissingStep(next)
    if (!missing) {
      guidingRef.current = false
      lastGuidedStep.current = null
      setActivating(false)
      await rescheduleAllNativeGroups()
      return
    }
    if (lastGuidedStep.current === missing) {
      guidingRef.current = false
      setActivating(false)
      return
    }
    lastGuidedStep.current = missing
    await runStep(missing)
  }
  const continueGuidedRef = useRef(continueGuided)
  continueGuidedRef.current = continueGuided

  const activateAll = async () => {
    setActivating(true)
    guidingRef.current = true
    lastGuidedStep.current = null
    await ensureNativeNotificationsReady()
    const next = await refreshStatus()
    if (next.notifications) {
      void registerNativeFcmPush()
      await rescheduleAllNativeGroups()
    }
    await continueGuided(next)
  }

  const onResume = useCallback(async () => {
    if (!asked.current) return
    const next = await refreshAfterResume()
    if (next.notifications) void registerNativeFcmPush()
    if (guidingRef.current) {
      await continueGuidedRef.current(next)
    }
    if (!sheetOpen && localStorage.getItem(SHEET_SHOWN_KEY) === '1') {
      const missingCritical = !next.overlay || !next.fullScreenIntent
      if (missingCritical && localStorage.getItem(HINT_DISMISS_KEY) !== '1') {
        setHintOpen(true)
      } else if (!missingCritical) {
        setHintOpen(false)
      }
    }
  }, [refreshAfterResume, sheetOpen])

  useEffect(() => {
    if (!isBloomoraNativeApp() || asked.current) return
    asked.current = true
    void (async () => {
      await ensureNativeNotificationsReady()
      const next = await refreshStatus()
      if (next.notifications) void registerNativeFcmPush()
      const shown = localStorage.getItem(SHEET_SHOWN_KEY) === '1'
      if (!shown) {
        setSheetOpen(true)
        return
      }
      const missingCritical = !next.overlay || !next.fullScreenIntent
      if (missingCritical && localStorage.getItem(HINT_DISMISS_KEY) !== '1') {
        setHintOpen(true)
      }
    })()
  }, [refreshStatus])

  useEffect(() => {
    if (!isBloomoraNativeApp()) return
    const openPanel = () => {
      setHintOpen(false)
      setSheetOpen(true)
      void refreshStatus()
    }
    window.addEventListener(NATIVE_NOTIFICATIONS_PANEL_EVENT, openPanel)
    return () => window.removeEventListener(NATIVE_NOTIFICATIONS_PANEL_EVENT, openPanel)
  }, [refreshStatus])

  useEffect(() => {
    if (!isBloomoraNativeApp()) return
    const onVis = () => {
      if (document.visibilityState !== 'visible') return
      void onResume()
    }
    document.addEventListener('visibilitychange', onVis)
    window.addEventListener('focus', onVis)
    let removeApp: (() => void) | undefined
    void import('@capacitor/app')
      .then(({ App }) =>
        App.addListener('appStateChange', ({ isActive }) => {
          if (isActive) void onResume()
        }),
      )
      .then((handle) => {
        removeApp = () => {
          void handle.remove()
        }
      })
      .catch(() => undefined)
    return () => {
      document.removeEventListener('visibilitychange', onVis)
      window.removeEventListener('focus', onVis)
      removeApp?.()
    }
  }, [onResume])

  if (!isBloomoraNativeApp()) return null

  const closeSheet = (persist: boolean) => {
    guidingRef.current = false
    lastGuidedStep.current = null
    setActivating(false)
    if (persist) markSheetShown()
    setSheetOpen(false)
    void refreshAfterResume().then((next) => {
      const missingCritical = !next.overlay || !next.fullScreenIntent
      if (persist && missingCritical && localStorage.getItem(HINT_DISMISS_KEY) !== '1') {
        setHintOpen(true)
      }
    })
  }

  const allReady = status ? !nativePermissionsIncomplete(status) : false

  if (sheetOpen) {
    return (
      <div className="fixed inset-0 z-[70] flex items-end justify-center">
        <button
          type="button"
          aria-label="Cerrar"
          className="absolute inset-0 border-0 bg-[color:var(--bloomora-overlay)] p-0"
          onClick={() => closeSheet(true)}
        />
        <div
          role="dialog"
          aria-modal="true"
          aria-labelledby="bloomora-perm-title"
          className="relative z-[1] flex max-h-[min(88dvh,40rem)] w-[min(100%,34rem)] flex-col gap-[1.125rem] overflow-y-auto rounded-t-[2.125rem] border-t border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] px-[clamp(1.3125rem,5vw,2.125rem)] pb-[max(1.75rem,env(safe-area-inset-bottom))] pt-[0.8125rem] shadow-[0_-12px_34px_rgba(0,0,0,0.18)]"
        >
          <span
            aria-hidden
            className="mx-auto h-[0.3125rem] w-[3.4375rem] rounded-full bg-[color:var(--bloomora-border-strong)] opacity-60"
          />
          <div className="text-center">
            <h2
              id="bloomora-perm-title"
              className="text-[1.3125rem] font-bold text-[color:var(--bloomora-text)]"
            >
              Notificaciones
            </h2>
            <p className="mt-1 text-sm text-[color:var(--bloomora-text-muted)]">
              Activa todos los avisos de Bloomora desde un solo lugar.
            </p>
          </div>

          {!allReady ? (
            <button
              type="button"
              disabled={activating}
              className="min-h-12 rounded-full bg-[color:var(--bloomora-accent)] text-sm font-bold text-[color:var(--bloomora-accent-on)] disabled:opacity-70"
              onClick={() => void activateAll()}
            >
              Activar notificaciones
            </button>
          ) : (
            <div className="flex flex-col gap-2">
              <p className="text-center text-sm font-bold text-[color:var(--bloomora-accent)]">
                Todas las notificaciones activas
              </p>
              <button
                type="button"
                className="min-h-12 rounded-full bg-[color:var(--bloomora-accent)] text-sm font-bold text-[color:var(--bloomora-accent-on)]"
                onClick={() => {
                  void (async () => {
                    const ok = await scheduleNativeTestNotification(5)
                    setTestHint(
                      ok
                        ? 'Listo: la alarma de prueba sonará en 5 segundos.'
                        : 'Activa las notificaciones para probar la alarma.',
                    )
                  })()
                }}
              >
                Probar alarma ahora
              </button>
              {testHint ? (
                <p className="text-center text-xs text-[color:var(--bloomora-text-muted)]">
                  {testHint}
                </p>
              ) : null}
            </div>
          )}

          <ul className="flex flex-col gap-[0.8125rem]">
            {STEPS.map((step) => {
              const done = status ? step.ok(status) : false
              return (
                <li key={step.id}>
                  <button
                    type="button"
                    className="flex w-full items-start gap-3 rounded-[1.125rem] bg-[color:var(--bloomora-surface-1)] p-[0.8125rem] text-left ring-1 ring-[color:var(--bloomora-border)]"
                    onClick={() => {
                      if (!done) void runStep(step.id)
                    }}
                  >
                    <span className="mt-0.5 grid size-8 shrink-0 place-items-center rounded-full bg-[color:var(--bloomora-surface-3)] text-[color:var(--bloomora-accent)] ring-1 ring-[color:var(--bloomora-border)]">
                      <StepIcon id={step.id} />
                    </span>
                    <div className="min-w-0 flex-1">
                      <div className="flex items-center gap-2">
                        <p className="min-w-0 flex-1 text-sm font-bold text-[color:var(--bloomora-text)]">
                          {step.title}
                        </p>
                        <span
                          className={
                            done
                              ? 'shrink-0 rounded-full bg-[color:var(--bloomora-accent)] px-2 py-0.5 text-[0.6875rem] font-bold text-[color:var(--bloomora-accent-on)]'
                              : 'shrink-0 rounded-full bg-[color:var(--bloomora-surface-3)] px-2 py-0.5 text-[0.6875rem] font-bold text-[color:var(--bloomora-accent)] ring-1 ring-[color:var(--bloomora-border)]'
                          }
                        >
                          {done ? 'Activo' : 'Falta'}
                        </span>
                      </div>
                      <p className="mt-1 truncate text-xs text-[color:var(--bloomora-text-muted)]">
                        {step.why}
                      </p>
                      {step.note && !done ? (
                        <p className="mt-1 text-xs leading-relaxed text-[color:var(--bloomora-accent)]">
                          {step.note}
                        </p>
                      ) : null}
                    </div>
                  </button>
                </li>
              )
            })}
            <li>
              <button
                type="button"
                className="flex w-full items-start gap-3 rounded-[1.125rem] bg-[color:var(--bloomora-surface-1)] p-[0.8125rem] text-left ring-1 ring-[color:var(--bloomora-border)]"
                onClick={() => {
                  void (async () => {
                    await openAutoStartSettings()
                    try {
                      localStorage.setItem(AUTOSTART_CONFIGURED_KEY, '1')
                    } catch {
                      /* ignore */
                    }
                    setAutoStartConfigured(true)
                  })()
                }}
              >
                <span className="mt-0.5 grid size-8 shrink-0 place-items-center rounded-full bg-[color:var(--bloomora-surface-3)] text-[color:var(--bloomora-accent)] ring-1 ring-[color:var(--bloomora-border)]">
                  <StepIcon id="autostart" />
                </span>
                <div className="min-w-0 flex-1">
                  <div className="flex items-center gap-2">
                    <p className="min-w-0 flex-1 text-sm font-bold text-[color:var(--bloomora-text)]">
                      Inicio automático
                    </p>
                    <span
                      className={
                        autoStartConfigured
                          ? 'shrink-0 rounded-full bg-[color:var(--bloomora-accent)] px-2 py-0.5 text-[0.6875rem] font-bold text-[color:var(--bloomora-accent-on)]'
                          : 'shrink-0 rounded-full bg-[color:var(--bloomora-surface-3)] px-2 py-0.5 text-[0.6875rem] font-bold text-[color:var(--bloomora-accent)] ring-1 ring-[color:var(--bloomora-border)]'
                      }
                    >
                      {autoStartConfigured ? 'Activo' : 'Activar'}
                    </span>
                  </div>
                  <p className="mt-1 truncate text-xs text-[color:var(--bloomora-text-muted)]">
                    Evita que el sistema bloquee avisos al cerrar la app.
                  </p>
                </div>
              </button>
            </li>
          </ul>

          <div className="grid grid-cols-2 gap-[0.8125rem]">
            <button
              type="button"
              className="min-h-11 rounded-full bg-[color:var(--bloomora-surface-3)] text-sm font-bold text-[color:var(--bloomora-text)] ring-1 ring-[color:var(--bloomora-border)]"
              onClick={() => closeSheet(true)}
            >
              Más tarde
            </button>
            <button
              type="button"
              className="min-h-11 rounded-full bg-[color:var(--bloomora-accent)] text-sm font-bold text-[color:var(--bloomora-accent-on)]"
              onClick={() => closeSheet(true)}
            >
              Listo
            </button>
          </div>
          <button
            type="button"
            className="text-center text-xs font-bold text-[color:var(--bloomora-text-muted)] underline-offset-2 hover:underline"
            onClick={() => void openNativeAppSettings()}
          >
            Abrir Bloomora en Ajustes
          </button>
        </div>
      </div>
    )
  }

  if (!hintOpen) return null

  return (
    <div className="fixed inset-x-0 bottom-[calc(4.5rem+env(safe-area-inset-bottom))] z-[60] px-3">
      <div className="mx-auto flex max-w-md items-start gap-3 rounded-2xl border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] p-3 shadow-[0_10px_28px_rgba(91,74,140,0.16)]">
        <div className="min-w-0 flex-1">
          <p className="text-sm font-bold text-[color:var(--bloomora-text)]">Falta un permiso de alarma</p>
          <p className="mt-1 text-xs leading-relaxed text-[color:var(--bloomora-text-muted)]">
            Sin superposición o pantalla completa, la alarma puede quedar solo como aviso pequeño.
          </p>
          <div className="mt-2 flex flex-wrap gap-x-4 gap-y-1">
            <button
              type="button"
              className="text-xs font-bold text-[color:var(--bloomora-accent)] underline-offset-2 hover:underline"
              onClick={() => {
                setHintOpen(false)
                setSheetOpen(true)
              }}
            >
              Revisar permisos
            </button>
          </div>
        </div>
        <button
          type="button"
          aria-label="Cerrar"
          className="shrink-0 rounded-full px-2 py-1 text-[color:var(--bloomora-text-muted)]"
          onClick={() => {
            try {
              localStorage.setItem(HINT_DISMISS_KEY, '1')
            } catch {
              /* ignore */
            }
            setHintOpen(false)
          }}
        >
          <CloseIcon />
        </button>
      </div>
    </div>
  )
}
