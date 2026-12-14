import { useCallback, useEffect, useMemo, useRef, useState } from 'react'
import type { AgendaTask } from '@/data/dashboardMock'
import { BloomyAlarmModal } from '@/components/BloomyAlarmModal'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import { useAgendaStartSoonAlerts } from '@/hooks/useAgendaStartSoonAlerts'
import { useBloomoraAgenda } from '@/hooks/useBloomoraAgenda'
import { useBloomoraProfile } from '@/hooks/useBloomoraProfile'
import { startGoalAlarmLoop, stopGoalAlarmLoop } from '@/lib/goalAlarmSounds'
import { isBloomoraNativeApp } from '@/lib/nativePlatform'
import {
  addNativeNotificationListeners,
  ensureNativeNotificationsReady,
} from '@/lib/push/nativeNotifications'
import {
  cancelPushGroup,
  enableBloomoraPush,
  schedulePushGroup,
  type PushItem,
} from '@/lib/push/bloomoraPush'
import {
  addDaysToDateKey,
  formatMinutes12h,
  toDateKeyLocal,
} from '@/utils/agendaTime'

/** Convierte las tareas de un día en avisos push: inicio −2 min y fin de bloque. */
function buildAgendaPushItems(dayKey: string, tasks: AgendaTask[]): PushItem[] {
  const [y, m, d] = dayKey.split('-').map(Number)
  const midnight = new Date(y, m - 1, d).getTime()
  return tasks
    .filter((t) => !t.completed)
    .flatMap((t) => [
      {
        sendAt: midnight + (t.startMin - 2) * 60_000,
        title: '¡Recuerda!',
        body: `En 2 minutos empieza «${t.title}» · ${formatMinutes12h(t.startMin)}`,
        tag: `bloomora-agenda-start-${dayKey}-${t.id}`,
        url: '/app/agenda',
      },
      {
        sendAt: midnight + t.endMin * 60_000,
        title: 'Bloomora · Agenda',
        body: `Terminó el bloque «${t.title}» · ${formatMinutes12h(t.endMin)}`,
        tag: `bloomora-agenda-end-${dayKey}-${t.id}`,
        url: '/app/agenda',
      },
    ])
}

type Snooze = { taskId: string; dueAt: number; title: string; startMin: number }

export function AgendaStartSoonHost() {
  const { cedula, phone } = useUserPhone()
  const { data: profile } = useBloomoraProfile(phone)
  const notifyOn = profile == null || profile.notify_agenda_block_end !== false

  const [todayKey, setTodayKey] = useState(() => toDateKeyLocal(new Date()))
  const [clockNow, setClockNow] = useState(() => new Date())
  const [snoozes, setSnoozes] = useState<Snooze[]>([])
  const [forced, setForced] = useState<{
    title: string
    startMin: number
    taskId: string
  } | null>(null)
  const ringingRef = useRef(false)

  useEffect(() => {
    const sync = () => setTodayKey(toDateKeyLocal(new Date()))
    sync()
    const id = window.setInterval(sync, 20_000)
    const onVis = () => {
      if (document.visibilityState === 'visible') sync()
    }
    document.addEventListener('visibilitychange', onVis)
    return () => {
      window.clearInterval(id)
      document.removeEventListener('visibilitychange', onVis)
    }
  }, [])

  const todayQuery = useBloomoraAgenda(cedula, todayKey)
  const tasks = todayQuery.data ?? []
  const dayKeys = useMemo(
    () => [0, 1, 2, 3, 4, 5, 6].map((n) => addDaysToDateKey(todayKey, n)),
    [todayKey],
  )
  const day1Key = dayKeys[1]!
  const day1Query = useBloomoraAgenda(cedula, day1Key)
  const day2Query = useBloomoraAgenda(cedula, dayKeys[2]!)
  const day3Query = useBloomoraAgenda(cedula, dayKeys[3]!)
  const { prompt, dismiss } = useAgendaStartSoonAlerts(todayKey, tasks, {
    enabled: notifyOn && !!cedula,
  })

  const active = forced ?? (prompt
    ? { title: prompt.title, startMin: prompt.startMin, taskId: prompt.taskId }
    : null)

  const dismissAlarm = useCallback(() => {
    ringingRef.current = false
    stopGoalAlarmLoop()
    setForced(null)
    dismiss()
  }, [dismiss])

  // Sonido + reloj mientras el modal está abierto.
  useEffect(() => {
    if (!active) {
      ringingRef.current = false
      stopGoalAlarmLoop()
      return
    }
    if (!ringingRef.current) {
      ringingRef.current = true
      startGoalAlarmLoop('campana')
    }
    setClockNow(new Date())
    const id = window.setInterval(() => setClockNow(new Date()), 1000)
    return () => window.clearInterval(id)
  }, [active])

  useEffect(() => () => stopGoalAlarmLoop(), [])

  // Posponer: reaparece a los 5 min.
  useEffect(() => {
    if (active || snoozes.length === 0) return
    const tick = () => {
      const now = Date.now()
      const due = snoozes.find((s) => now >= s.dueAt)
      if (!due) return
      setSnoozes((prev) => prev.filter((s) => s.taskId !== due.taskId))
      setForced({
        taskId: due.taskId,
        title: due.title,
        startMin: due.startMin,
      })
    }
    const id = window.setInterval(tick, 3_000)
    return () => window.clearInterval(id)
  }, [active, snoozes])

  // Avisos de agenda (hoy + varios días): nativos en APK / web push en navegador.
  const lastPushSigRef = useRef<string | null>(null)
  const agendaDaysReady =
    todayQuery.isSuccess &&
    day1Query.isSuccess &&
    day2Query.isSuccess &&
    day3Query.isSuccess

  useEffect(() => {
    if (!cedula) return
    if (!notifyOn) {
      if (lastPushSigRef.current !== 'off') {
        lastPushSigRef.current = 'off'
        void cancelPushGroup('agenda')
      }
      return
    }
    if (!agendaDaysReady) return
    const byDay: Array<{ key: string; tasks: AgendaTask[] }> = [
      { key: todayKey, tasks },
      { key: day1Key, tasks: day1Query.data ?? [] },
      { key: dayKeys[2]!, tasks: day2Query.data ?? [] },
      { key: dayKeys[3]!, tasks: day3Query.data ?? [] },
    ]
    const items = byDay.flatMap((d) => buildAgendaPushItems(d.key, d.tasks))
    const sig = JSON.stringify(
      items.map((i) => [i.sendAt, i.body, i.tag]).sort(),
    )
    if (sig === lastPushSigRef.current) return
    lastPushSigRef.current = sig
    void (async () => {
      await enableBloomoraPush()
      if (isBloomoraNativeApp()) await ensureNativeNotificationsReady()
      await schedulePushGroup('agenda', items)
    })()
  }, [
    cedula,
    notifyOn,
    todayKey,
    day1Key,
    dayKeys,
    tasks,
    day1Query.data,
    day2Query.data,
    day3Query.data,
    agendaDaysReady,
  ])

  useEffect(() => {
    const onVis = () => {
      if (document.visibilityState === 'visible') lastPushSigRef.current = null
    }
    document.addEventListener('visibilitychange', onVis)
    return () => document.removeEventListener('visibilitychange', onVis)
  }, [])

  // Si llega la notificación nativa de agenda-start, abre el modal Bloomy.
  useEffect(() => {
    if (!isBloomoraNativeApp()) return
    return addNativeNotificationListeners({
      onReceived: (extra) => {
        if (extra?.kind !== 'agenda') return
        const tag = typeof extra.tag === 'string' ? extra.tag : ''
        if (!tag.includes('agenda-start-')) return
        const task = tasks.find((t) => tag.endsWith(`-${t.id}`) && !t.completed)
        if (task) {
          setForced({
            taskId: task.id,
            title: task.title,
            startMin: task.startMin,
          })
          return
        }
        // Fallback: parsear título desde el tag no siempre trae nombre.
        setForced({
          taskId: tag,
          title: 'tu bloque de agenda',
          startMin: 0,
        })
      },
      onAction: (extra) => {
        if (extra?.kind !== 'agenda') return
        const tag = typeof extra.tag === 'string' ? extra.tag : ''
        if (!tag.includes('agenda-start-')) return
        const task = tasks.find((t) => tag.endsWith(`-${t.id}`) && !t.completed)
        if (task) {
          setForced({
            taskId: task.id,
            title: task.title,
            startMin: task.startMin,
          })
        }
      },
    })
  }, [tasks])

  if (!active) return null

  const timeLabel =
    active.startMin > 0
      ? formatMinutes12h(active.startMin)
      : formatMinutes12h(
          clockNow.getHours() * 60 + clockNow.getMinutes(),
        )

  return (
    <BloomyAlarmModal
      title="¡Recuerda!"
      subtitle="En breve empieza tu bloque"
      detail={`${active.title} · ${timeLabel}`}
      clockNow={clockNow}
      actions={[
        {
          label: 'Entendido',
          onClick: dismissAlarm,
          variant: 'primary',
        },
        {
          label: 'Posponer 5 min',
          onClick: () => {
            const snap = active
            dismissAlarm()
            setSnoozes((prev) => [
              ...prev.filter((s) => s.taskId !== snap.taskId),
              {
                taskId: snap.taskId,
                title: snap.title,
                startMin: snap.startMin,
                dueAt: Date.now() + 5 * 60 * 1000,
              },
            ])
          },
        },
        { label: 'Detener', onClick: dismissAlarm, variant: 'muted' },
      ]}
    />
  )
}
