import { useCallback, useEffect, useRef, useState } from 'react'
import { isBloomoraNativeApp } from '@/lib/nativePlatform'
import {
  ensureNativeNotificationsReady,
  getNativePermissionStatus,
  openBatteryOptimizationSettings,
  openExactAlarmSettings,
  openFullScreenIntentSettings,
  openNativeAppSettings,
  openOverlaySettings,
  type NativePermissionStatus,
} from '@/lib/push/nativeNotifications'

const SHEET_SHOWN_KEY = 'bloomora:permissions-sheet-shown'
const HINT_DISMISS_KEY = 'bloomora:permissions-hint-dismissed'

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
  actionLabel: string
  ok: (s: NativePermissionStatus) => boolean
}

const STEPS: StepDef[] = [
  {
    id: 'notifications',
    title: 'Notificaciones',
    why: 'Para que Bloomora pueda avisarte a la hora justa.',
    actionLabel: 'Permitir',
    ok: (s) => s.notifications,
  },
  {
    id: 'exact',
    title: 'Alarmas exactas',
    why: 'Así el aviso llega en el minuto exacto, aunque la app esté cerrada.',
    actionLabel: 'Abrir ajuste',
    ok: (s) => s.exactAlarms,
  },
  {
    id: 'fullScreen',
    title: 'Pantalla completa',
    why: 'Permite que la alarma cubra la pantalla bloqueada, como la del celular.',
    actionLabel: 'Abrir ajuste',
    ok: (s) => s.fullScreenIntent,
  },
  {
    id: 'overlay',
    title: 'Mostrar sobre otras apps',
    why: 'Para que la alarma se abra sola aunque Bloomora esté cerrada.',
    note: 'Si el interruptor sale gris, toca «Permitir ajustes restringidos» y vuelve a activarlo.',
    actionLabel: 'Abrir ajuste',
    ok: (s) => s.overlay,
  },
  {
    id: 'battery',
    title: 'Batería sin restricción',
    why: 'Evita que el sistema detenga Bloomora y borre las alarmas programadas.',
    note: 'En Infinix o Tecno: activa también Inicio automático y pon el candado a Bloomora en Recientes.',
    actionLabel: 'Quitar restricción',
    ok: (s) => s.battery,
  },
]

function CheckIcon({ done }: { done: boolean }) {
  return (
    <span
      aria-hidden
      className={
        done
          ? 'grid size-8 shrink-0 place-items-center rounded-full bg-[color:var(--bloomora-accent)] text-[color:var(--bloomora-accent-on)]'
          : 'grid size-8 shrink-0 place-items-center rounded-full bg-[color:var(--bloomora-surface-3)] text-[color:var(--bloomora-text-muted)] ring-1 ring-[color:var(--bloomora-border)]'
      }
    >
      <svg viewBox="0 0 24 24" className="size-4" fill="none" stroke="currentColor" strokeWidth="2.4" strokeLinecap="round" strokeLinejoin="round">
        {done ? (
          <path d="M20 6 9 17l-5-5" />
        ) : (
          <circle cx="12" cy="12" r="7" />
        )}
      </svg>
    </span>
  )
}

function StepIcon({ id }: { id: StepId }) {
  const paths: Record<StepId, string> = {
    notifications: 'M6 8a6 6 0 0 1 12 0c0 7 3 9 3 9H3s3-2 3-9ZM10 21a2 2 0 0 0 4 0',
    exact: 'M12 21a9 9 0 1 0 0-18 9 9 0 0 0 0 18ZM12 7v5l3 2',
    fullScreen: 'M8 3H5a2 2 0 0 0-2 2v3M16 3h3a2 2 0 0 1 2 2v3M8 21H5a2 2 0 0 1-2-2v-3M16 21h3a2 2 0 0 0 2-2v-3',
    overlay: 'M12 3 4 9v12h16V9l-8-6ZM9 21V12h6v9',
    battery: 'M10 3h4M7 6h10a2 2 0 0 1 2 2v11a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2Z',
  }
  return (
    <svg viewBox="0 0 24 24" className="size-[1.125rem] shrink-0 text-[color:var(--bloomora-accent)]" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" aria-hidden>
      <path d={paths[id]} />
    </svg>
  )
}

/**
 * En APK: hoja de bienvenida con todos los permisos de alarma en un solo flujo,
 * más un aviso pequeño si luego faltan superposición o pantalla completa.
 */
export function NativeNotificationsHost() {
  const asked = useRef(false)
  const [sheetOpen, setSheetOpen] = useState(false)
  const [hintOpen, setHintOpen] = useState(false)
  const [status, setStatus] = useState<NativePermissionStatus | null>(null)

  const refresh = useCallback(async () => {
    await ensureNativeNotificationsReady()
    const next = await getNativePermissionStatus()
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

  useEffect(() => {
    if (!isBloomoraNativeApp() || asked.current) return
    asked.current = true
    void (async () => {
      const next = await refresh()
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
  }, [refresh])

  useEffect(() => {
    if (!isBloomoraNativeApp()) return
    const onVis = () => {
      if (document.visibilityState !== 'visible' || !asked.current) return
      void (async () => {
        const next = await refresh()
        if (!sheetOpen && localStorage.getItem(SHEET_SHOWN_KEY) === '1') {
          const missingCritical = !next.overlay || !next.fullScreenIntent
          if (missingCritical && localStorage.getItem(HINT_DISMISS_KEY) !== '1') {
            setHintOpen(true)
          } else if (!missingCritical) {
            setHintOpen(false)
          }
        }
      })()
    }
    document.addEventListener('visibilitychange', onVis)
    return () => document.removeEventListener('visibilitychange', onVis)
  }, [refresh, sheetOpen])

  if (!isBloomoraNativeApp()) return null

  const runStep = async (id: StepId) => {
    if (id === 'notifications') {
      await ensureNativeNotificationsReady()
      await refresh()
      return
    }
    if (id === 'exact') await openExactAlarmSettings()
    else if (id === 'fullScreen') await openFullScreenIntentSettings()
    else if (id === 'overlay') await openOverlaySettings()
    else await openBatteryOptimizationSettings()
  }

  const closeSheet = (persist: boolean) => {
    if (persist) markSheetShown()
    setSheetOpen(false)
    void refresh().then((next) => {
      const missingCritical = !next.overlay || !next.fullScreenIntent
      if (persist && missingCritical && localStorage.getItem(HINT_DISMISS_KEY) !== '1') {
        setHintOpen(true)
      }
    })
  }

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
          className="relative z-[1] flex max-h-[min(88dvh,40rem)] w-[min(100%,34rem)] flex-col gap-[1.125rem] overflow-y-auto rounded-t-[2.125rem] border-t border-[color:var(--bloomora-border)] bg-bloomora-white px-[clamp(1.3125rem,5vw,2.125rem)] pb-[max(1.75rem,env(safe-area-inset-bottom))] pt-[0.8125rem] shadow-[0_-12px_34px_rgba(0,0,0,0.18)]"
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
              Para que tus alarmas suenen
            </h2>
            <p className="mt-1 text-sm text-[color:var(--bloomora-text-muted)]">
              Un solo recorrido. Cada permiso tiene un porqué; al volver de Ajustes se marca solo.
            </p>
          </div>

          <ul className="flex flex-col gap-[0.8125rem]">
            {STEPS.map((step) => {
              const done = status ? step.ok(status) : false
              return (
                <li
                  key={step.id}
                  className="flex items-start gap-3 rounded-[1.125rem] bg-[color:var(--bloomora-surface-1)] p-[0.8125rem] ring-1 ring-[color:var(--bloomora-border)]"
                >
                  <CheckIcon done={done} />
                  <div className="min-w-0 flex-1">
                    <div className="flex items-center gap-2">
                      <StepIcon id={step.id} />
                      <p className="text-sm font-bold text-[color:var(--bloomora-text)]">
                        {step.title}
                      </p>
                    </div>
                    <p className="mt-1 text-xs leading-relaxed text-[color:var(--bloomora-text-muted)]">
                      {step.why}
                    </p>
                    {step.note ? (
                      <p className="mt-1 text-xs leading-relaxed text-[color:var(--bloomora-accent)]">
                        {step.note}
                      </p>
                    ) : null}
                    {!done ? (
                      <button
                        type="button"
                        className="mt-2 text-xs font-bold text-[color:var(--bloomora-accent)] underline-offset-2 hover:underline"
                        onClick={() => void runStep(step.id)}
                      >
                        {step.actionLabel}
                      </button>
                    ) : (
                      <p className="mt-2 text-xs font-bold text-[color:var(--bloomora-accent)]">
                        Listo
                      </p>
                    )}
                  </div>
                </li>
              )
            })}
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
            Abrir ficha de Bloomora en Ajustes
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
          <p className="text-sm font-bold text-bloomora-deep">Falta un permiso de alarma</p>
          <p className="mt-1 text-xs leading-relaxed text-bloomora-text-muted">
            Sin superposición o pantalla completa, la alarma puede quedar solo como aviso pequeño.
          </p>
          <div className="mt-2 flex flex-wrap gap-x-4 gap-y-1">
            <button
              type="button"
              className="text-xs font-bold text-bloomora-violet underline-offset-2 hover:underline"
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
          className="shrink-0 rounded-full px-2 py-1 text-sm font-bold text-bloomora-text-muted"
          onClick={() => {
            try {
              localStorage.setItem(HINT_DISMISS_KEY, '1')
            } catch {
              /* ignore */
            }
            setHintOpen(false)
          }}
        >
          ✕
        </button>
      </div>
    </div>
  )
}
