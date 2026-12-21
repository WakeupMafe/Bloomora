import type { MockGoalRow } from '@/data/dashboardMock'
import { splitLeadingEmoji } from '@/features/goals/goalProgress'
import { getCompletedDaysForMonth } from '@/features/goals/goalTrackerUtils'
import type { PushItem } from '@/lib/push/bloomoraPush'
import { addDaysToDateKey, toDateKeyLocal } from '@/utils/agendaTime'

export const SAD_FALLBACK_MIN = 20 * 60

type GoalReminder = NonNullable<MockGoalRow['reminder']>

/** Domingo = 7, lunes = 1 … sábado = 6. */
function isoWeekday(date: Date): number {
  const js = date.getDay()
  return js === 0 ? 7 : js
}

function dateFromKey(key: string): Date {
  const [y, m, d] = key.split('-').map(Number)
  return new Date(y, m - 1, d)
}

function isKeyInsideGoal(goal: MockGoalRow, key: string): boolean {
  if (goal.fecha_inicio != null && key < goal.fecha_inicio) return false
  if (goal.fecha_fin != null && key > goal.fecha_fin) return false
  return true
}

function weekdayMatches(reminder: GoalReminder | undefined, date: Date): boolean {
  if (reminder?.enabled && reminder.days.length > 0) {
    return reminder.days.includes(isoWeekday(date))
  }
  return true
}

function alertMinute(reminder: GoalReminder | undefined): number {
  return reminder?.enabled && reminder.timeMin != null
    ? reminder.timeMin
    : SAD_FALLBACK_MIN
}

function isDayMarked(goal: MockGoalRow, date: Date): boolean {
  return getCompletedDaysForMonth(
    goal,
    date.getFullYear(),
    date.getMonth(),
  ).includes(date.getDate())
}

export function getMissedGoalsToday(goals: MockGoalRow[], now: Date): MockGoalRow[] {
  const todayKey = toDateKeyLocal(now)
  const minutes = now.getHours() * 60 + now.getMinutes()
  return goals.filter((goal) => {
    if (goal.estado !== 'Activa') return false
    if (!isKeyInsideGoal(goal, todayKey)) return false
    if (!weekdayMatches(goal.reminder, now)) return false
    if (isDayMarked(goal, now)) return false
    return minutes >= alertMinute(goal.reminder)
  })
}

export function buildGoalSadPushItems(goals: MockGoalRow[], now: Date): PushItem[] {
  const todayKey = toDateKeyLocal(now)
  const dayKeys = [todayKey, addDaysToDateKey(todayKey, 1)]
  const nowMs = now.getTime()
  const items: PushItem[] = []

  for (const goal of goals) {
    if (goal.estado !== 'Activa') continue
    const minute = alertMinute(goal.reminder)
    const name = splitLeadingEmoji(goal.title).name
    for (const key of dayKeys) {
      if (!isKeyInsideGoal(goal, key)) continue
      const day = dateFromKey(key)
      if (!weekdayMatches(goal.reminder, day)) continue
      if (isDayMarked(goal, day)) continue
      const sendAt = day.getTime() + minute * 60_000
      if (sendAt <= nowMs) continue
      items.push({
        sendAt,
        title: 'Bloomy está triste 🥺',
        body: `Bloomy está triste porque olvidaste seguir con tu meta ${name}`,
        tag: `bloomora-goal-sad-${goal.id}-${key}`,
        url: '/app/goals/overview',
      })
    }
  }

  return items
}
