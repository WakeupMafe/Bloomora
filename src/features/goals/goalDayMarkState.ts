import type { QueryClient } from '@tanstack/react-query'
import type { MockGoalRow } from '@/data/dashboardMock'
import { goalDateKey, type GoalMarkValue } from '@/features/goals/goalMeasure'
import { buildGoalProgressInsights, monthKey } from '@/features/goals/goalTrackerUtils'
import { dbGoalToUi } from '@/services/supabase/goalMappers'
import type { SetGoalDayMarkResult } from '@/services/supabase/goalMarksRepo'

export type GoalDayMutationVars = {
  goalId: string
  year: number
  monthIndex0: number
  day: number
  done: boolean
  /** C11: valores del día (cantidad o macros). */
  value?: GoalMarkValue | null
}

function patchDayValues(
  current: MockGoalRow['dayValues'],
  dateKey: string,
  value: GoalMarkValue | null | undefined,
  done: boolean,
): MockGoalRow['dayValues'] {
  if (!done) {
    if (!current?.[dateKey]) return current
    const next = { ...current }
    delete next[dateKey]
    return Object.keys(next).length > 0 ? next : undefined
  }
  if (!value || (value.amount == null && !value.macroAmounts)) return current
  return { ...(current ?? {}), [dateKey]: value }
}

export function goalsQueryKey(cedula: string | null) {
  return ['goals', cedula] as const
}

function formatProgressLabel(
  previous: string | undefined,
  progreso: number,
  objetivo: number,
): string | undefined {
  if (!previous || !/\d+\s*\/\s*\d+/.test(previous)) return previous
  return previous.replace(/\d+\s*\/\s*\d+/, `${progreso} / ${objetivo}`)
}

export function withGoalDay(
  goals: MockGoalRow[] | undefined,
  vars: GoalDayMutationVars,
): MockGoalRow[] | undefined {
  if (!goals) return goals
  return goals.map((goal) => (goal.id === vars.goalId ? patchGoalDay(goal, vars) : goal))
}

function patchGoalDay(goal: MockGoalRow, vars: GoalDayMutationVars): MockGoalRow {
  const key = monthKey(vars.year, vars.monthIndex0)
  const prev = goal.completedDaysByMonth?.[key] ?? []
  const wasMarked = prev.includes(vars.day)
  const nextDays = vars.done
    ? wasMarked
      ? prev
      : [...prev, vars.day].sort((a, b) => a - b)
    : prev.filter((day) => day !== vars.day)
  const completedDaysByMonth = {
    ...(goal.completedDaysByMonth ?? {}),
    [key]: nextDays,
  }
  const insights = buildGoalProgressInsights(completedDaysByMonth)
  const now = new Date()
  const progreso = (
    completedDaysByMonth[monthKey(now.getFullYear(), now.getMonth())] ?? []
  ).length
  const objetivo = goal.objetivo > 0 ? goal.objetivo : 30
  const percent = Math.min(100, Math.round((progreso / objetivo) * 100))
  const baseTotal = goal.totalMarkedDays ?? insights.totalDiasCumplidos
  const totalMarkedDays = vars.done
    ? baseTotal + (wasMarked ? 0 : 1)
    : Math.max(0, baseTotal - (wasMarked ? 1 : 0))
  const estado: MockGoalRow['estado'] = progreso >= objetivo ? 'Completada' : 'Activa'

  return {
    ...goal,
    completedDaysByMonth,
    dayValues: patchDayValues(
      goal.dayValues,
      goalDateKey(vars.year, vars.monthIndex0, vars.day),
      vars.value,
      vars.done,
    ),
    progreso,
    percent,
    streak: insights.diasConsecutivos,
    totalMarkedDays,
    estado,
    label: formatProgressLabel(goal.label, progreso, objetivo),
  }
}

function applyPendingDays(
  serverDays: number[],
  yearMonth: string,
  pending: GoalDayMutationVars[],
): number[] {
  const set = new Set(serverDays)
  for (const item of pending) {
    if (monthKey(item.year, item.monthIndex0) !== yearMonth) continue
    if (item.done) set.add(item.day)
    else set.delete(item.day)
  }
  return [...set].sort((a, b) => a - b)
}

export function mergeGoalDayMarkResult(
  goals: MockGoalRow[] | undefined,
  result: SetGoalDayMarkResult,
  pending: GoalDayMutationVars[] = [],
): MockGoalRow[] | undefined {
  if (!goals) return goals
  const goalId = String(result.goal.id)
  const sameGoal = pending.filter((item) => item.goalId === goalId)
  const days = applyPendingDays(result.days, result.yearMonth, sameGoal)
  return goals.map((goal) => {
    if (goal.id !== goalId) return goal
    const completedDaysByMonth = {
      ...(goal.completedDaysByMonth ?? {}),
      [result.yearMonth]: days,
    }
    const dayValues = result.dateKey
      ? patchDayValues(
          goal.dayValues,
          result.dateKey,
          result.value,
          result.value != null,
        )
      : goal.dayValues
    const ui = dbGoalToUi(
      result.goal,
      completedDaysByMonth,
      {
        totalDays: result.totalDays,
        currentStreak: result.currentStreak,
      },
      dayValues,
    )
    if (sameGoal.length === 0) return ui
    const insights = buildGoalProgressInsights(completedDaysByMonth)
    return {
      ...ui,
      streak: insights.diasConsecutivos,
      completedDaysByMonth,
    }
  })
}

export function mergeGoalDayMarkResults(
  qc: QueryClient,
  cedula: string,
  results: SetGoalDayMarkResult[],
): void {
  if (results.length === 0) return
  const key = goalsQueryKey(cedula)
  qc.setQueryData<MockGoalRow[]>(key, (curr) => {
    if (!curr) return curr
    const pending = pendingGoalDayVars(qc, cedula)
    return results.reduce<MockGoalRow[] | undefined>(
      (rows, result) => mergeGoalDayMarkResult(rows, result, pending),
      curr,
    )
  })
}

export function pendingGoalDayVars(
  qc: QueryClient,
  cedula: string,
): GoalDayMutationVars[] {
  return qc
    .getMutationCache()
    .findAll({ mutationKey: ['set-goal-day', cedula], status: 'pending' })
    .map((mutation) => mutation.state.variables as GoalDayMutationVars | undefined)
    .filter((vars): vars is GoalDayMutationVars => !!vars?.goalId)
}
