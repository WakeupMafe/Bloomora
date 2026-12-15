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
 * Fallback Bloomy para avisos que aún llegan por LocalNotifications.
 * C28 · rutinas, goals-alarm y test van solo por AlarmManager + BloomoraAlarmActivity;
 * no abrir un segundo modal encima de la Activity nativa.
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
    // Cubiertos por BloomoraAlarmActivity (pantalla completa nativa).
    if (
      kind === 'goals-alarm' ||
      kind === 'rutinas' ||
      kind === 'rutina-alarm' ||
      kind === 'test' ||
      kind === 'agenda' ||
      String(extra.tag || '').includes('bloomora-test')
    ) {
      return
    }
    if (document.querySelector('[role="alertdialog"]')) return
    if (ringing.current) return

    ringing.current = true
    setClockNow(new Date())
    setAlarm({
      title: '¡Recuerda!',
      subtitle: 'Aviso de Bloomora',
      detail: 'Toca para continuar',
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
