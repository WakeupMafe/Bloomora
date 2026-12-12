import type { MockGoalRow } from '@/data/dashboardMock'
import type { PushItem } from '@/lib/push/bloomoraPush'
import { splitLeadingEmoji } from '@/features/goals/goalProgress'
import { getCompletedDaysForMonth } from '@/features/goals/goalTrackerUtils'
import { addLocalDays, startOfLocalDay, toDateKeyLocal } from '@/utils/agendaTime'

/** Minutos de gracia tras la hora: el alarm sigue pudiendo aparecer si la app estaba en segundo plano. */
export const GOAL_ALARM_GRACE_MIN = 10

function isoWeekday(now: Date): number {
  const js = now.getDay()
  return js === 0 ? 7 : js
}

export function matchesGoalReminderDay(days: number[], now: Date): boolean {
  if (days.length === 0) return true
  return days.includes(isoWeekday(now))
}

export function isGoalDoneOnDate(goal: MockGoalRow, date: Date): boolean {
  return getCompletedDaysForMonth(
    goal,
    date.getFullYear(),
    date.getMonth(),
  ).includes(date.getDate())
}

export function goalAlarmFiredKey(
  goalId: string,
  dayKey: string,
  timeMin: number,
): string {
  return `bloomora:goal-alarm-fired:${goalId}:${dayKey}:${timeMin}`
}

export function hasGoalAlarmFired(
  goalId: string,
  dayKey: string,
  timeMin: number,
): boolean {
  try {
    return localStorage.getItem(goalAlarmFiredKey(goalId, dayKey, timeMin)) === '1'
  } catch {
    return false
  }
}

export function markGoalAlarmFired(
  goalId: string,
  dayKey: string,
  timeMin: number,
): void {
  try {
    localStorage.setItem(goalAlarmFiredKey(goalId, dayKey, timeMin), '1')
  } catch {
    /* ignore */
  }
}

/**
 * ¿Debe sonar la alarma ahora?
 * Incluye gracia de hasta GOAL_ALARM_GRACE_MIN minutos por si el timer se atrasó.
 */
export function shouldFireGoalAlarmNow(
  goal: MockGoalRow,
  now: Date,
): boolean {
  if (goal.estado !== 'Activa' || !goal.reminder?.enabled) return false
  const timeMin = goal.reminder.timeMin
  if (timeMin == null) return false
  if (!matchesGoalReminderDay(goal.reminder.days, now)) return false
  if (isGoalDoneOnDate(goal, now)) return false

  const nowMin = now.getHours() * 60 + now.getMinutes()
  if (nowMin < timeMin) return false
  if (nowMin > timeMin + GOAL_ALARM_GRACE_MIN) return false

  const dayKey = toDateKeyLocal(now)
  if (hasGoalAlarmFired(goal.id, dayKey, timeMin)) return false
  return true
}

/** Próximas ocurrencias de alarma (hoy + N días) para programar push/local. */
export function buildGoalAlarmPushItems(
  goals: MockGoalRow[],
  now = new Date(),
  daysAhead = 7,
): PushItem[] {
  const items: PushItem[] = []
  const today = startOfLocalDay(now)
  const nowMs = now.getTime()

  for (let offset = 0; offset <= daysAhead; offset += 1) {
    const day = addLocalDays(today, offset)
    const dayKey = toDateKeyLocal(day)
    for (const goal of goals) {
      if (goal.estado !== 'Activa' || !goal.reminder?.enabled) continue
      const timeMin = goal.reminder.timeMin
      if (timeMin == null) continue
      if (!matchesGoalReminderDay(goal.reminder.days, day)) continue
      if (isGoalDoneOnDate(goal, day)) continue

      const sendAt = startOfLocalDay(day).getTime() + timeMin * 60_000
      if (sendAt <= nowMs + 1000) continue

      const name = splitLeadingEmoji(goal.title).name
      items.push({
        sendAt,
        title: '¡Recuerda!',
        body: `Estás comprometido con ${name}`,
        tag: `bloomora-goal-alarm-${goal.id}-${dayKey}`,
        url: '/app',
      })
    }
  }

  return items.sort((a, b) => a.sendAt - b.sendAt)
}
