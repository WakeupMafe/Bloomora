import { useCallback, useEffect, useRef, useState } from 'react'
import { BloomyAlarmModal } from '@/components/BloomyAlarmModal'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import { useGoalMeasure } from '@/contexts/GoalMeasureContext'
import {
  buildGoalAlarmPushItems,
  isGoalDoneOnDate,
  markGoalAlarmFired,
  shouldFireGoalAlarmNow,
} from '@/features/goals/goalAlarmReminders'
import { needsMeasure } from '@/features/goals/goalMeasure'
import { splitLeadingEmoji } from '@/features/goals/goalProgress'
import { useBloomoraGoals, useSetGoalDayMutation } from '@/hooks/useBloomoraGoals'
import { startGoalAlarmLoop, stopGoalAlarmLoop } from '@/lib/goalAlarmSounds'
import { isBloomoraNativeApp } from '@/lib/nativePlatform'
import { enableBloomoraPush, schedulePushGroup } from '@/lib/push/bloomoraPush'
import {
  addNativeNotificationListeners,
  ensureNativeNotificationsReady,
} from '@/lib/push/nativeNotifications'
import { toDateKeyLocal } from '@/utils/agendaTime'
import type { MockGoalRow } from '@/data/dashboardMock'

type Snooze = {
  goalId: string
  dueAt: number
}

export function GoalAlarmHost() {
  const { cedula } = useUserPhone()
  const { data: goals = [], isSuccess } = useBloomoraGoals(cedula)
  const setDayMut = useSetGoalDayMutation(cedula)
  const { askMeasure } = useGoalMeasure()
  const [activeId, setActiveId] = useState<string | null>(null)
  const [snoozes, setSnoozes] = useState<Snooze[]>([])
  const [clockNow, setClockNow] = useState(() => new Date())
  const ringingId = useRef<string | null>(null)
  const lastPushSigRef = useRef<string | null>(null)
  const goalsRef = useRef(goals)
  goalsRef.current = goals

  const activeGoal = goals.find((goal) => goal.id === activeId) ?? null

  const dismissAlarm = useCallback(() => {
    ringingId.current = null
    stopGoalAlarmLoop()
    setActiveId(null)
  }, [])

  const triggerAlarm = useCallback((goal: MockGoalRow, now: Date) => {
    if (ringingId.current) return
    const timeMin = goal.reminder?.timeMin
    if (timeMin == null) return

    ringingId.current = goal.id
    markGoalAlarmFired(goal.id, toDateKeyLocal(now), timeMin)
    setSnoozes((prev) => prev.filter((item) => item.goalId !== goal.id))
    setActiveId(goal.id)
    setClockNow(now)
    startGoalAlarmLoop(goal.reminder?.sound ?? 'amanecer')
  }, [])

  const triggerAlarmByGoalId = useCallback(
    (goalId: string) => {
      const goal = goalsRef.current.find((g) => g.id === goalId)
      if (!goal) return
      triggerAlarm(goal, new Date())
    },
    [triggerAlarm],
  )

  const scan = useCallback(() => {
    if (activeId || ringingId.current) return
    const now = new Date()
    const nowMs = now.getTime()

    for (const goal of goals) {
      const snoozeDue = snoozes.some(
        (item) => item.goalId === goal.id && nowMs >= item.dueAt,
      )
      if (!snoozeDue && !shouldFireGoalAlarmNow(goal, now)) continue
      triggerAlarm(goal, now)
      break
    }
  }, [activeId, goals, snoozes, triggerAlarm])

  useEffect(() => {
    if (!cedula) return
    scan()
    const id = window.setInterval(scan, 3_000)
    const onVisibility = () => {
      if (document.visibilityState === 'visible') scan()
    }
    document.addEventListener('visibilitychange', onVisibility)
    window.addEventListener('focus', onVisibility)
    return () => {
      window.clearInterval(id)
      document.removeEventListener('visibilitychange', onVisibility)
      window.removeEventListener('focus', onVisibility)
    }
  }, [cedula, scan])

  useEffect(() => {
    if (!cedula || !isSuccess) return
    // No reprogramar con lista vacía: borraría alarmas nativas ya guardadas.
    if (goals.length === 0) return
    const items = buildGoalAlarmPushItems(goals, new Date(), 7)
    const sig = JSON.stringify(
      items.map((i) => [i.sendAt, i.tag, i.body]).sort(),
    )
    if (sig === lastPushSigRef.current) return
    lastPushSigRef.current = sig
    void (async () => {
      await enableBloomoraPush()
      if (isBloomoraNativeApp()) {
        await ensureNativeNotificationsReady()
      }
      await schedulePushGroup('goals-alarm', items)
    })()
  }, [cedula, isSuccess, goals])

  useEffect(() => {
    if (!isBloomoraNativeApp()) return
    return addNativeNotificationListeners({
      onReceived: (extra) => {
        if (extra?.kind !== 'goals-alarm' || typeof extra.goalId !== 'string') return
        triggerAlarmByGoalId(extra.goalId)
      },
      onAction: (extra) => {
        if (extra?.kind !== 'goals-alarm' || typeof extra.goalId !== 'string') return
        triggerAlarmByGoalId(extra.goalId)
      },
    })
  }, [triggerAlarmByGoalId])

  useEffect(() => {
    if (!activeId || !activeGoal) return
    if (isGoalDoneOnDate(activeGoal, new Date())) dismissAlarm()
  }, [activeId, activeGoal, dismissAlarm, goals])

  useEffect(() => {
    if (!activeId) return
    const id = window.setInterval(() => setClockNow(new Date()), 1000)
    return () => window.clearInterval(id)
  }, [activeId])

  useEffect(() => () => stopGoalAlarmLoop(), [])

  if (!activeGoal) return null

  const shownGoal = activeGoal
  const goalName = splitLeadingEmoji(shownGoal.title).name

  async function markDoneToday() {
    const goal = shownGoal
    dismissAlarm()
    let value = null
    if (needsMeasure(goal)) {
      value = await askMeasure(goal)
      if (!value) return
    }
    const now = new Date()
    setDayMut.mutate({
      goalId: goal.id,
      year: now.getFullYear(),
      monthIndex0: now.getMonth(),
      day: now.getDate(),
      done: true,
      value,
    })
  }

  function snoozeFiveMinutes() {
    const goalId = shownGoal.id
    dismissAlarm()
    setSnoozes((prev) => [
      ...prev.filter((item) => item.goalId !== goalId),
      { goalId, dueAt: Date.now() + 5 * 60 * 1000 },
    ])
  }

  return (
    <BloomyAlarmModal
      title="¡Recuerda!"
      subtitle="Estás comprometido con"
      detail={goalName}
      clockNow={clockNow}
      actions={[
        { label: 'Marcar hecha hoy', onClick: markDoneToday, variant: 'primary' },
        { label: 'Posponer 5 min', onClick: snoozeFiveMinutes },
        { label: 'Detener', onClick: dismissAlarm, variant: 'muted' },
      ]}
    />
  )
}
