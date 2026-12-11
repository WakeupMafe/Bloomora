import { useCallback, useEffect, useRef, useState } from 'react'
import bunnyWavePng from '@/assets/bloomy/bunny_wave_512.png'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import { useGoalMeasure } from '@/contexts/GoalMeasureContext'
import { needsMeasure } from '@/features/goals/goalMeasure'
import { splitLeadingEmoji } from '@/features/goals/goalProgress'
import { getCompletedDaysForMonth } from '@/features/goals/goalTrackerUtils'
import { useBloomoraGoals, useSetGoalDayMutation } from '@/hooks/useBloomoraGoals'
import { startGoalAlarmLoop, stopGoalAlarmLoop } from '@/lib/goalAlarmSounds'
import {
  formatMinutes12h,
  minutesSinceMidnightLocal,
  toDateKeyLocal,
} from '@/utils/agendaTime'
import type { MockGoalRow } from '@/data/dashboardMock'

type Snooze = {
  goalId: string
  dueAt: number
}

function isoWeekday(now: Date): number {
  const js = now.getDay()
  return js === 0 ? 7 : js
}

function matchesReminderDay(days: number[], now: Date): boolean {
  if (days.length === 0) return true
  return days.includes(isoWeekday(now))
}

function isDoneToday(goal: MockGoalRow, now: Date): boolean {
  return getCompletedDaysForMonth(goal, now.getFullYear(), now.getMonth()).includes(
    now.getDate(),
  )
}

function firedStorageKey(goalId: string, now: Date, minute: number): string {
  return `bloomora:goal-alarm-fired:${goalId}:${toDateKeyLocal(now)}:${minute}`
}

function hasFiredThisMinute(goalId: string, now: Date, minute: number): boolean {
  try {
    return localStorage.getItem(firedStorageKey(goalId, now, minute)) === '1'
  } catch {
    return false
  }
}

function markFiredThisMinute(goalId: string, now: Date, minute: number) {
  try {
    localStorage.setItem(firedStorageKey(goalId, now, minute), '1')
  } catch {
    /* almacenamiento no disponible */
  }
}

export function GoalAlarmHost() {
  const { cedula } = useUserPhone()
  const { data: goals = [] } = useBloomoraGoals(cedula)
  const setDayMut = useSetGoalDayMutation(cedula)
  const { askMeasure } = useGoalMeasure()
  const [activeId, setActiveId] = useState<string | null>(null)
  const [snoozes, setSnoozes] = useState<Snooze[]>([])
  const [clockNow, setClockNow] = useState(() => new Date())
  const ringingId = useRef<string | null>(null)

  const activeGoal = goals.find((goal) => goal.id === activeId) ?? null

  const dismissAlarm = useCallback(() => {
    ringingId.current = null
    stopGoalAlarmLoop()
    setActiveId(null)
  }, [])

  const triggerAlarm = useCallback((goal: MockGoalRow, now: Date, minute: number) => {
    if (ringingId.current) return
    ringingId.current = goal.id
    markFiredThisMinute(goal.id, now, minute)
    setSnoozes((prev) => prev.filter((item) => item.goalId !== goal.id))
    setActiveId(goal.id)
    setClockNow(now)
    startGoalAlarmLoop(goal.reminder?.sound ?? 'amanecer')
    const goalName = splitLeadingEmoji(goal.title).name
    if (
      document.hidden &&
      typeof Notification !== 'undefined' &&
      Notification.permission === 'granted'
    ) {
      try {
        new Notification('¡Recuerda!', {
          body: 'Estás comprometido con ' + goalName,
          tag: 'bloomora-goal-' + goal.id,
          requireInteraction: true,
        })
      } catch {
        /* el navegador rechazó la notificación */
      }
    }
  }, [])

  const scan = useCallback(() => {
    if (activeId || ringingId.current) return
    const now = new Date()
    const minute = minutesSinceMidnightLocal(now)
    const nowMs = now.getTime()
    for (const goal of goals) {
      if (goal.estado !== 'Activa' || !goal.reminder?.enabled) continue
      if (goal.reminder.timeMin == null) continue
      if (!matchesReminderDay(goal.reminder.days, now)) continue
      if (isDoneToday(goal, now)) continue
      const snoozeDue = snoozes.some(
        (item) => item.goalId === goal.id && nowMs >= item.dueAt,
      )
      const timeHit = minute === goal.reminder.timeMin
      if (!timeHit && !snoozeDue) continue
      if (hasFiredThisMinute(goal.id, now, minute)) continue
      triggerAlarm(goal, now, minute)
      break
    }
  }, [activeId, goals, snoozes, triggerAlarm])

  useEffect(() => {
    if (!cedula) return
    scan()
    const id = window.setInterval(scan, 15_000)
    const onVisibility = () => scan()
    document.addEventListener('visibilitychange', onVisibility)
    return () => {
      window.clearInterval(id)
      document.removeEventListener('visibilitychange', onVisibility)
    }
  }, [cedula, scan])

  useEffect(() => {
    if (!activeId) return
    if (activeGoal && !isDoneToday(activeGoal, new Date())) return
    dismissAlarm()
  }, [activeId, activeGoal, dismissAlarm])

  useEffect(() => {
    if (!activeId) return
    const id = window.setInterval(() => setClockNow(new Date()), 1000)
    return () => window.clearInterval(id)
  }, [activeId])

  useEffect(() => () => stopGoalAlarmLoop(), [])

  if (!activeGoal) return null

  const shownGoal = activeGoal
  const goalName = splitLeadingEmoji(shownGoal.title).name
  const clockLabel = formatMinutes12h(minutesSinceMidnightLocal(clockNow))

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
    <div className="fixed inset-0 z-[290] grid place-items-center bg-[color:var(--bloomora-overlay)] p-4">
      <div
        role="alertdialog"
        aria-modal="true"
        aria-labelledby="goal-alarm-title"
        className="w-[min(100%-2rem,24rem)] rounded-[28px] border border-[color:var(--bloomora-border)] bg-bloomora-white px-5 pb-5 pt-6 text-center text-bloomora-deep shadow-[var(--bloomora-card-shadow)]"
      >
        <p className="text-[clamp(2.25rem,8vw,3.25rem)] font-extrabold tabular-nums leading-none tracking-tight">
          {clockLabel}
        </p>

        <div className="relative mx-auto mt-4 grid size-32 place-items-center">
          <span className="goal-alarm-pulse absolute inset-1 rounded-full bg-[color:var(--bloomora-accent)]/20" />
          <img
            src={bunnyWavePng}
            alt=""
            width={112}
            height={112}
            className="goal-alarm-bloomy relative size-28 object-contain"
          />
        </div>

        <h2 id="goal-alarm-title" className="mt-3 text-2xl font-extrabold tracking-tight">
          ¡Recuerda!
        </h2>
        <p className="mt-1 text-sm font-medium text-[color:var(--bloomora-text-muted)]">
          Estás comprometido con
        </p>
        <p className="mt-1 text-lg font-bold leading-snug">{goalName}</p>

        <div className="mt-5 grid gap-2.5">
          <button
            type="button"
            onClick={markDoneToday}
            className="inline-flex min-h-12 w-full items-center justify-center rounded-pill bg-[color:var(--bloomora-accent-bg)] px-4 text-base font-bold text-[color:var(--bloomora-accent-on)] shadow-[0_4px_12px_rgba(232,155,184,0.35)] transition hover:brightness-105 focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[color:var(--bloomora-focus)]"
          >
            Marcar hecha hoy
          </button>
          <button
            type="button"
            onClick={snoozeFiveMinutes}
            className="inline-flex min-h-12 w-full items-center justify-center rounded-pill border-2 border-[color:var(--bloomora-border)] bg-bloomora-white px-4 text-base font-bold text-bloomora-deep transition hover:bg-[color:var(--bloomora-surface-3)] focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[color:var(--bloomora-focus)]"
          >
            Posponer 5 min
          </button>
          <button
            type="button"
            onClick={dismissAlarm}
            className="inline-flex min-h-12 w-full items-center justify-center rounded-pill border-2 border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-3)] px-4 text-base font-bold text-[color:var(--bloomora-text-muted)] transition hover:bg-bloomora-white focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[color:var(--bloomora-focus)]"
          >
            Detener
          </button>
        </div>
      </div>

      <style>{`
        @keyframes goal-alarm-bloomy {
          0%, 100% { transform: translateY(0) rotate(0deg); }
          18% { transform: translateY(-7px) rotate(-8deg); }
          36% { transform: translateY(0) rotate(7deg); }
          54% { transform: translateY(-5px) rotate(-5deg); }
          72% { transform: translateY(0) rotate(3deg); }
        }
        @keyframes goal-alarm-pulse {
          0%, 100% { transform: scale(0.9); opacity: 0.55; }
          50% { transform: scale(1.08); opacity: 0.18; }
        }
        .goal-alarm-bloomy {
          transform-origin: 50% 85%;
          animation: goal-alarm-bloomy 1.6s ease-in-out infinite;
        }
        .goal-alarm-pulse {
          animation: goal-alarm-pulse 1.6s ease-in-out infinite;
        }
      `}</style>
    </div>
  )
}
