import { useCallback, useEffect, useRef, useState } from 'react'
import { isBloomoraNativeApp } from '@/lib/nativePlatform'
import {
  ensureNativeNotificationsReady,
  getNativeAlarmHealth,
  openBatteryOptimizationSettings,
  openExactAlarmSettings,
  openNativeAppSettings,
} from '@/lib/push/nativeNotifications'

const BATTERY_HINT_KEY = 'bloomora:battery-hint-dismissed'

type Issue = 'notifications' | 'exact' | 'battery' | null

const COPY: Record<Exclude<Issue, null>, { title: string; body: string }> = {
  notifications: {
    title: 'Activa las notificaciones',
    body: 'Sin este permiso Bloomora no puede avisarte cuándo empieza una tarea ni cuándo termina tu Pomodoro.',
  },
  exact: {
    title: 'Permite las alarmas exactas',
    body: 'Así los avisos llegan a la hora justa, aunque Bloomora esté cerrada.',
  },
  battery: {
    title: 'Que tus avisos lleguen con la app cerrada',
    body: 'Tu celular puede detener Bloomora para ahorrar batería y borrar los avisos programados. Quita la restricción de batería. En Infinix o Tecno activa también Inicio automático y bloquea Bloomora en Recientes; no la fuerces a detenerse.',
  },
}

/**
 * En APK: pide permiso de notificaciones y explica los permisos que hacen
 * llegar los avisos con la app cerrada (alarmas exactas y batería).
 */
export function NativeNotificationsHost() {
  const asked = useRef(false)
  const [issue, setIssue] = useState<Issue>(null)

  const check = useCallback(async () => {
    const granted = await ensureNativeNotificationsReady()
    if (!granted) {
      setIssue('notifications')
      return
    }
    const health = await getNativeAlarmHealth()
    if (!health.exact) {
      setIssue('exact')
      return
    }
    if (!health.battery && localStorage.getItem(BATTERY_HINT_KEY) !== '1') {
      setIssue('battery')
      return
    }
    setIssue(null)
  }, [])

  useEffect(() => {
    if (!isBloomoraNativeApp() || asked.current) return
    asked.current = true
    void check()
  }, [check])

  // Al volver de Ajustes, revisar otra vez.
  useEffect(() => {
    if (!isBloomoraNativeApp()) return
    const onVis = () => {
      if (document.visibilityState === 'visible' && asked.current) void check()
    }
    document.addEventListener('visibilitychange', onVis)
    return () => document.removeEventListener('visibilitychange', onVis)
  }, [check])

  if (!isBloomoraNativeApp() || !issue) return null

  const copy = COPY[issue]
  const onPrimary = () => {
    if (issue === 'notifications') void check()
    else if (issue === 'exact') void openExactAlarmSettings()
    else void openBatteryOptimizationSettings()
  }
  const primaryLabel =
    issue === 'notifications'
      ? 'Permitir'
      : issue === 'exact'
        ? 'Permitir alarmas'
        : 'Quitar restricción'
  const onClose = () => {
    if (issue === 'battery') localStorage.setItem(BATTERY_HINT_KEY, '1')
    setIssue(null)
  }

  return (
    <div className="fixed inset-x-0 bottom-[calc(4.5rem+env(safe-area-inset-bottom))] z-[60] px-3">
      <div className="mx-auto flex max-w-md items-start gap-3 rounded-2xl border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] p-3 shadow-[0_10px_28px_rgba(91,74,140,0.16)]">
        <div className="min-w-0 flex-1">
          <p className="text-sm font-bold text-bloomora-deep">{copy.title}</p>
          <p className="mt-1 text-xs leading-relaxed text-bloomora-text-muted">
            {copy.body}
          </p>
          <div className="mt-2 flex flex-wrap gap-x-4 gap-y-1">
            <button
              type="button"
              className="text-xs font-bold text-bloomora-violet underline-offset-2 hover:underline"
              onClick={onPrimary}
            >
              {primaryLabel}
            </button>
            <button
              type="button"
              className="text-xs font-bold text-bloomora-text-muted underline-offset-2 hover:underline"
              onClick={() => void openNativeAppSettings()}
            >
              Ajustes de la app
            </button>
          </div>
        </div>
        <button
          type="button"
          aria-label="Cerrar"
          className="shrink-0 rounded-full px-2 py-1 text-sm font-bold text-bloomora-text-muted"
          onClick={onClose}
        >
          ✕
        </button>
      </div>
    </div>
  )
}
