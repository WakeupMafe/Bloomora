import { useCallback, useEffect, useRef, useState } from 'react'
import { BloomyAlarmModal } from '@/components/BloomyAlarmModal'
import { startGoalAlarmLoop, stopGoalAlarmLoop } from '@/lib/goalAlarmSounds'
import { isBloomoraNativeApp } from '@/lib/nativePlatform'
import {
  addNativeNotificationListeners,
  type NativeNotificationExtra,
} from '@/lib/push/nativeNotifications'

type WakeAlarm = {
  title: string
  subtitle: string
  detail: string
}

/**
 * Si Android abre Bloomora por full-screen intent / toque de notificación
 * y no hay host específico que capture el aviso, muestra el modal Bloomy.
 */
export function AlarmWakeHost() {
  const [alarm, setAlarm] = useState<WakeAlarm | null>(null)
  const [clockNow, setClockNow] = useState(() => new Date())
  const ringing = useRef(false)

  const dismiss = useCallback(() => {
    ringing.current = false
    stopGoalAlarmLoop()
    setAlarm(null)
  }, [])

  const wake = useCallback((extra: NativeNotificationExtra) => {
    const kind = extra.kind
    if (
      kind !== 'goals-alarm' &&
      kind !== 'agenda' &&
      kind !== 'rutinas' &&
      kind !== 'test' &&
      !String(extra.tag || '').includes('bloomora-test')
    ) {
      return
    }
    // Si ya hay un modal de meta/agenda/rutina activo, no pisar.
    if (document.querySelector('[role="alertdialog"]')) return
    if (ringing.current) return

    ringing.current = true
    const detail =
      kind === 'agenda'
        ? 'Tu bloque de agenda'
        : kind === 'rutinas'
          ? 'Tu rutina'
          : kind === 'goals-alarm'
            ? 'Tu meta'
            : 'Aviso de Bloomora'

    setClockNow(new Date())
    setAlarm({
      title: '¡Recuerda!',
      subtitle:
        kind === 'agenda'
          ? 'En breve empieza tu bloque'
          : kind === 'rutinas'
            ? 'Toca tu rutina'
            : 'Estás comprometido con',
      detail,
    })
    startGoalAlarmLoop('amanecer')
  }, [])

  useEffect(() => {
    if (!isBloomoraNativeApp()) return
    return addNativeNotificationListeners({
      onReceived: wake,
      onAction: wake,
    })
  }, [wake])

  useEffect(() => {
    if (!alarm) return
    const id = window.setInterval(() => setClockNow(new Date()), 1000)
    return () => window.clearInterval(id)
  }, [alarm])

  useEffect(() => () => stopGoalAlarmLoop(), [])

  if (!alarm) return null

  return (
    <BloomyAlarmModal
      title={alarm.title}
      subtitle={alarm.subtitle}
      detail={alarm.detail}
      clockNow={clockNow}
      actions={[
        { label: 'Entendido', onClick: dismiss, variant: 'primary' },
        { label: 'Detener', onClick: dismiss, variant: 'muted' },
      ]}
    />
  )
}
