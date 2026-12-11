import type { SupabaseClient } from '@supabase/supabase-js'
import {
  parseMarkValue,
  type GoalMarkValue,
  type MacroValues,
} from '@/features/goals/goalMeasure'
import { monthKey } from '@/features/goals/goalTrackerUtils'
import type { GoalDbRow } from '@/services/supabase/goalsRepo'

export type GoalDayMarkRow = {
  goal_id: number
  user_cedula: string
  year_month: string
  day: number
  amount?: number | string | null
  macro_amounts?: Record<string, unknown> | null
}

export type GoalMarkStats = {
  totalDays: number
  currentStreak: number
}

/** Meta devuelta por `set_goal_day_mark`, más los días del mes tocado. */
export type SetGoalDayMarkResult = {
  goal: GoalDbRow
  yearMonth: string
  days: number[]
  totalDays: number
  currentStreak: number
  /** C11: día tocado (`YYYY-MM-DD`) y sus valores (null si no hay). */
  dateKey: string
  value: GoalMarkValue | null
}

/** Meses de calendario que el tablero pide de una vez (incluye el mes en curso). */
export const GOAL_MARKS_WINDOW_MONTHS = 13

export function defaultMarksSince(now = new Date()): string {
  const start = new Date(now.getFullYear(), now.getMonth() - (GOAL_MARKS_WINDOW_MONTHS - 1), 1)
  return monthKey(start.getFullYear(), start.getMonth())
}

/** YYYY-MM del inicio más antiguo, para no pedir marcas anteriores a cualquier meta. */
export function earliestGoalMonth(
  goals: Array<{ start_date: string | null; created_at: string }>,
): string | null {
  let min: string | null = null
  for (const goal of goals) {
    const fromStart = goal.start_date?.trim().slice(0, 7)
    const ym =
      fromStart && /^\d{4}-\d{2}$/.test(fromStart)
        ? fromStart
        : monthFromTimestamp(goal.created_at)
    if (!ym) continue
    if (!min || ym < min) min = ym
  }
  return min
}

function monthFromTimestamp(iso: string | null | undefined): string | null {
  if (!iso) return null
  const d = new Date(iso)
  if (Number.isNaN(d.getTime())) return null
  return monthKey(d.getFullYear(), d.getMonth())
}

export function goalMarkDateIso(year: number, monthIndex0: number, day: number): string {
  return `${year}-${String(monthIndex0 + 1).padStart(2, '0')}-${String(day).padStart(2, '0')}`
}

function isoFromYearMonth(yearMonth: string, day: number): string {
  const m = /^(\d{4})-(\d{2})$/.exec(yearMonth)
  if (!m || day < 1 || day > 31) {
    throw new Error('Fecha inválida para el día marcado.')
  }
  return `${m[1]}-${m[2]}-${String(day).padStart(2, '0')}`
}

/**
 * Marcas del usuario desde `sinceYearMonth` (YYYY-MM, inclusive).
 * `beforeYearMonth` acota el extremo superior, exclusivo.
 */
export async function fetchMarksByUser(
  sb: SupabaseClient,
  userCedula: string,
  sinceYearMonth?: string,
  beforeYearMonth?: string,
): Promise<GoalDayMarkRow[]> {
  let query = sb
    .from('goal_day_marks')
    .select('goal_id, user_cedula, year_month, day, amount, macro_amounts')
    .eq('user_cedula', userCedula)
  if (sinceYearMonth) query = query.gte('year_month', sinceYearMonth)
  if (beforeYearMonth) query = query.lt('year_month', beforeYearMonth)
  const { data, error } = await query
  if (error) throw error
  return (data ?? []) as GoalDayMarkRow[]
}

export async function fetchGoalMarkStats(
  sb: SupabaseClient,
  userCedula: string,
): Promise<Map<number, GoalMarkStats>> {
  const { data, error } = await sb.rpc('goal_day_mark_stats', {
    p_user_cedula: userCedula,
  })
  const out = new Map<number, GoalMarkStats>()
  if (error) return out
  for (const row of (data ?? []) as Array<{
    goal_id: number
    total_days: number
    current_streak: number
  }>) {
    out.set(Number(row.goal_id), {
      totalDays: Number(row.total_days) || 0,
      currentStreak: Number(row.current_streak) || 0,
    })
  }
  return out
}

/** goal_id -> { YYYY-MM: [días] }. Un Set por mes y un sort al final. */
export function groupMarksByGoal(
  rows: GoalDayMarkRow[],
): Record<string, Record<string, number[]>> {
  const out: Record<string, Record<string, number[]>> = {}
  const seen: Record<string, Record<string, Set<number>>> = {}
  for (const row of rows) {
    const gid = String(row.goal_id)
    let byMonth = out[gid]
    let seenMonth = seen[gid]
    if (!byMonth || !seenMonth) {
      byMonth = {}
      seenMonth = {}
      out[gid] = byMonth
      seen[gid] = seenMonth
    }
    let days = byMonth[row.year_month]
    let monthSeen = seenMonth[row.year_month]
    if (!days || !monthSeen) {
      days = []
      monthSeen = new Set()
      byMonth[row.year_month] = days
      seenMonth[row.year_month] = monthSeen
    }
    if (monthSeen.has(row.day)) continue
    monthSeen.add(row.day)
    days.push(row.day)
  }
  for (const gid of Object.keys(out)) {
    const byMonth = out[gid]
    if (!byMonth) continue
    for (const ym of Object.keys(byMonth)) {
      byMonth[ym]?.sort((a, b) => a - b)
    }
  }
  return out
}

/** C11: goal_id -> { YYYY-MM-DD: valores }. Solo días con cantidad o macros. */
export function groupMarkValuesByGoal(
  rows: GoalDayMarkRow[],
): Record<string, Record<string, GoalMarkValue>> {
  const out: Record<string, Record<string, GoalMarkValue>> = {}
  for (const row of rows) {
    const value = parseMarkValue(row.amount, row.macro_amounts)
    if (!value) continue
    const gid = String(row.goal_id)
    const byDate = out[gid] ?? {}
    byDate[`${row.year_month}-${String(row.day).padStart(2, '0')}`] = value
    out[gid] = byDate
  }
  return out
}

function parseSetGoalDayMarkResult(data: unknown): SetGoalDayMarkResult {
  if (!data || typeof data !== 'object') {
    throw new Error('Respuesta vacía al guardar el día.')
  }
  const row = data as Record<string, unknown>
  if (!row.goal || typeof row.goal !== 'object') {
    throw new Error('Respuesta vacía al guardar el día.')
  }
  const daysRaw = Array.isArray(row.days) ? row.days : []
  return {
    goal: row.goal as GoalDbRow,
    yearMonth: String(row.year_month ?? ''),
    days: daysRaw.map((d) => Number(d)).filter((n) => Number.isFinite(n)),
    totalDays: Number(row.total_days ?? 0) || 0,
    currentStreak: Number(row.current_streak ?? 0) || 0,
    dateKey: String(row.date ?? ''),
    value: parseMarkValue(row.amount, row.macro_amounts),
  }
}

/** Una llamada a `set_goal_day_mark`. `done` es el estado deseado, no un toggle. */
export async function setGoalDayMark(
  sb: SupabaseClient,
  params: {
    goalId: number
    userCedula: string
    date: string
    done: boolean
    amount?: number | null
    macroAmounts?: MacroValues | null
  },
): Promise<SetGoalDayMarkResult> {
  const { data, error } = await sb.rpc('set_goal_day_mark', {
    p_goal_id: params.goalId,
    p_user_cedula: params.userCedula,
    p_date: params.date,
    p_done: params.done,
    p_amount: params.amount ?? null,
    p_macro_amounts: params.macroAmounts ?? null,
  })
  if (error) throw error
  return parseSetGoalDayMarkResult(data)
}

/** Agenda: varias metas del mismo día, una sola RPC. */
export async function setGoalDayMarksBulk(
  sb: SupabaseClient,
  params: {
    goalIds: number[]
    userCedula: string
    date: string
    done: boolean
    /** C11: goal_id → valores del día (solo metas con cantidad o macros). */
    values?: Record<string, GoalMarkValue>
  },
): Promise<SetGoalDayMarkResult[]> {
  const goalIds = [...new Set(params.goalIds)]
  if (goalIds.length === 0) return []
  const amounts: Record<string, number> = {}
  const macros: Record<string, MacroValues> = {}
  for (const [gid, value] of Object.entries(params.values ?? {})) {
    if (value.amount != null) amounts[gid] = value.amount
    if (value.macroAmounts) macros[gid] = value.macroAmounts
  }
  const { data, error } = await sb.rpc('set_goal_day_marks_bulk', {
    p_goal_ids: goalIds,
    p_user_cedula: params.userCedula,
    p_date: params.date,
    p_done: params.done,
    p_amounts: Object.keys(amounts).length > 0 ? amounts : null,
    p_macro_amounts: Object.keys(macros).length > 0 ? macros : null,
  })
  if (error) throw error
  const rows = Array.isArray(data) ? data : []
  return rows.map((row) => parseSetGoalDayMarkResult(row))
}

/**
 * @deprecated Usa `setGoalDayMark` con `done: true`.
 * Se conserva para quien aún importe este nombre. La RPC es idempotente.
 */
export async function ensureGoalDayMark(
  sb: SupabaseClient,
  params: {
    goalId: number
    userCedula: string
    yearMonth: string
    day: number
  },
): Promise<'added' | 'existing'> {
  await setGoalDayMark(sb, {
    goalId: params.goalId,
    userCedula: params.userCedula,
    date: isoFromYearMonth(params.yearMonth, params.day),
    done: true,
  })
  return 'added'
}

/**
 * @deprecated El servidor ya no alterna. Lee la fila y llama a `setGoalDayMark`
 * con el estado contrario. Los flujos nuevos envían `done` explícito.
 */
export async function toggleGoalDayMark(
  sb: SupabaseClient,
  params: {
    goalId: number
    userCedula: string
    yearMonth: string
    day: number
  },
): Promise<'added' | 'removed'> {
  const { goalId, userCedula, yearMonth, day } = params
  const { data: existing, error } = await sb
    .from('goal_day_marks')
    .select('goal_id')
    .eq('goal_id', goalId)
    .eq('user_cedula', userCedula)
    .eq('year_month', yearMonth)
    .eq('day', day)
    .maybeSingle()
  if (error) throw error
  const done = !existing
  await setGoalDayMark(sb, {
    goalId,
    userCedula,
    date: isoFromYearMonth(yearMonth, day),
    done,
  })
  return done ? 'added' : 'removed'
}
