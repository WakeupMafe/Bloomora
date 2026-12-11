import type { MockGoalRow } from '@/data/dashboardMock'
import {
  computeStreak,
  daysInMonth,
  getCompletedDaysForMonth,
  monthKey,
} from '@/features/goals/goalTrackerUtils'
import {
  MILESTONE_STREAKS,
  MIN_SHARE_DAYS,
  type ShareAchievementStats,
  type ShareDayCell,
  type ShareMilestoneKind,
  type ShareMonthGrid,
} from '@/features/share-achievement/shareAchievementTypes'

const MONTH_SHORT = [
  'ene',
  'feb',
  'mar',
  'abr',
  'may',
  'jun',
  'jul',
  'ago',
  'sep',
  'oct',
  'nov',
  'dic',
] as const

const MONTH_LONG = [
  'Enero',
  'Febrero',
  'Marzo',
  'Abril',
  'Mayo',
  'Junio',
  'Julio',
  'Agosto',
  'Septiembre',
  'Octubre',
  'Noviembre',
  'Diciembre',
] as const

const DAY_MS = 86_400_000

export function shareCategoryFromTotalDays(totalDays: number): string {
  if (totalDays >= 90) return 'Categoría Leyenda'
  if (totalDays >= 45) return 'Categoría Imparable'
  if (totalDays >= 21) return 'Categoría Master'
  if (totalDays >= 14) return 'Categoría Constante'
  return 'Categoría Principiante'
}

function toUtcMs(year: number, monthIndex0: number, day: number): number {
  return Date.UTC(year, monthIndex0, day)
}

function parseYm(ym: string): { year: number; monthIndex0: number } | null {
  const m = /^(\d{4})-(\d{2})$/.exec(ym)
  if (!m) return null
  const year = Number(m[1])
  const monthIndex0 = Number(m[2]) - 1
  if (!Number.isFinite(year) || monthIndex0 < 0 || monthIndex0 > 11) return null
  return { year, monthIndex0 }
}

function formatDayMonth(day: number, monthIndex0: number, year: number): string {
  return `${day} ${MONTH_SHORT[monthIndex0]} ${year}`
}

function formatCrossMonthRange(firstMs: number, lastMs: number): string {
  const a = new Date(firstMs)
  const b = new Date(lastMs)
  const ay = a.getUTCFullYear()
  const am = a.getUTCMonth()
  const ad = a.getUTCDate()
  const by = b.getUTCFullYear()
  const bm = b.getUTCMonth()
  const bd = b.getUTCDate()

  if (ay === by && am === bm && ad === bd) {
    return formatDayMonth(ad, am, ay)
  }
  if (ay === by && am === bm) {
    return `${ad} – ${bd} ${MONTH_SHORT[am]} ${ay}`
  }
  if (ay === by) {
    return `${ad} ${MONTH_SHORT[am]} – ${bd} ${MONTH_SHORT[bm]} ${ay}`
  }
  return `${ad} ${MONTH_SHORT[am]} ${ay} – ${bd} ${MONTH_SHORT[bm]} ${by}`
}

export function formatShareDateRange(
  startDay: number,
  endDay: number,
  monthIndex0: number,
  year: number,
): string {
  if (startDay === endDay) {
    return formatDayMonth(startDay, monthIndex0, year)
  }
  if (startDay === 1 && endDay === daysInMonth(year, monthIndex0)) {
    return `${MONTH_LONG[monthIndex0]} ${year}`
  }
  return `${startDay} – ${endDay} ${MONTH_SHORT[monthIndex0]} ${year}`
}

/** Mejor racha dentro de un mes (días marcados). */
export function bestStreakInMonth(completedDays: number[]): number {
  if (completedDays.length === 0) return 0
  const sorted = [...new Set(completedDays)].sort((a, b) => a - b)
  let best = 1
  let cur = 1
  for (let i = 1; i < sorted.length; i += 1) {
    if (sorted[i] === sorted[i - 1] + 1) {
      cur += 1
      best = Math.max(best, cur)
    } else {
      cur = 1
    }
  }
  return best
}

export function milestoneLabel(kind: ShareMilestoneKind): string {
  switch (kind) {
    case 'full':
      return 'Tracker completo'
    case 'month':
      return 'Solo este mes'
    case 'streak_7':
      return '7 días'
    case 'streak_15':
      return '15 días seguidos'
    case 'streak_30':
      return '30 días'
  }
}

type NormalizedGoalHistory = {
  monthsMap: Map<string, number[]>
  allDateMs: number[]
  allDateSet: Set<number>
}

function collectGoalHistory(
  goal: MockGoalRow,
  fallbackYear: number,
  fallbackMonthIndex0: number,
): NormalizedGoalHistory {
  const monthsMap = new Map<string, number[]>()
  const rawByMonth = goal.completedDaysByMonth ?? {}

  for (const [ym, rawDays] of Object.entries(rawByMonth)) {
    const parsed = parseYm(ym)
    if (!parsed || !Array.isArray(rawDays)) continue
    const dim = daysInMonth(parsed.year, parsed.monthIndex0)
    const clean = [
      ...new Set(
        rawDays.filter((d) => Number.isInteger(d) && d >= 1 && d <= dim),
      ),
    ].sort((a, b) => a - b)
    if (clean.length > 0) monthsMap.set(ym, clean)
  }

  if (monthsMap.size === 0) {
    const fallback = getCompletedDaysForMonth(
      goal,
      fallbackYear,
      fallbackMonthIndex0,
    )
    if (fallback.length > 0) {
      monthsMap.set(
        monthKey(fallbackYear, fallbackMonthIndex0),
        [...new Set(fallback)].sort((a, b) => a - b),
      )
    }
  }

  const allDateSet = new Set<number>()
  for (const [ym, days] of monthsMap.entries()) {
    const parsed = parseYm(ym)
    if (!parsed) continue
    for (const d of days) {
      allDateSet.add(toUtcMs(parsed.year, parsed.monthIndex0, d))
    }
  }
  const allDateMs = [...allDateSet].sort((a, b) => a - b)

  return { monthsMap, allDateMs, allDateSet }
}

function computeCrossMonthCurrentStreak(
  allDateSet: Set<number>,
  now: Date,
): number {
  if (allDateSet.size === 0) return 0
  let cursor = toUtcMs(now.getFullYear(), now.getMonth(), now.getDate())
  if (!allDateSet.has(cursor)) {
    cursor -= DAY_MS
  }
  let streak = 0
  while (allDateSet.has(cursor)) {
    streak += 1
    cursor -= DAY_MS
  }
  return streak
}

function computeCrossMonthBestStreak(allDateMs: number[]): number {
  if (allDateMs.length === 0) return 0
  let best = 1
  let cur = 1
  for (let i = 1; i < allDateMs.length; i += 1) {
    if (allDateMs[i] - allDateMs[i - 1] === DAY_MS) {
      cur += 1
      best = Math.max(best, cur)
    } else {
      cur = 1
    }
  }
  return best
}

function buildMonthGrid(
  year: number,
  monthIndex0: number,
  completedDays: number[],
  now: Date,
): ShareMonthGrid {
  const dim = daysInMonth(year, monthIndex0)
  const doneSet = new Set(completedDays)
  const sameMonth =
    now.getFullYear() === year && now.getMonth() === monthIndex0
  const maxMarked = completedDays.length > 0 ? Math.max(...completedDays) : 0
  const until = sameMonth
    ? Math.min(dim, Math.max(now.getDate(), maxMarked))
    : dim
  const cells: ShareDayCell[] = Array.from({ length: until }, (_, i) => {
    const day = i + 1
    return { day, done: doneSet.has(day) }
  })

  return {
    yearMonth: monthKey(year, monthIndex0),
    label: `${MONTH_LONG[monthIndex0]} ${year}`,
    shortLabel: `${MONTH_SHORT[monthIndex0].charAt(0).toUpperCase()}${MONTH_SHORT[monthIndex0].slice(1)} ${year}`,
    doneCount: completedDays.length,
    cells,
  }
}

function buildStatsForFullGoal(
  goal: MockGoalRow,
  year: number,
  monthIndex0: number,
  now = new Date(),
): ShareAchievementStats | null {
  const { monthsMap, allDateMs, allDateSet } = collectGoalHistory(
    goal,
    year,
    monthIndex0,
  )
  const totalDays = allDateMs.length
  if (totalDays < MIN_SHARE_DAYS) return null

  const firstMs = allDateMs[0]
  const lastMs = allDateMs[allDateMs.length - 1]
  const todayMs = toUtcMs(now.getFullYear(), now.getMonth(), now.getDate())
  const spanEndMs = allDateSet.has(todayMs)
    ? Math.max(lastMs, todayMs)
    : Math.max(lastMs, todayMs - DAY_MS)
  const spanDays = Math.max(
    totalDays,
    Math.floor((spanEndMs - firstMs) / DAY_MS) + 1,
  )
  const daysSkipped = Math.max(0, spanDays - totalDays)
  const current = computeCrossMonthCurrentStreak(allDateSet, now)
  const best = Math.max(computeCrossMonthBestStreak(allDateMs), current)
  const rawTarget = goal.progressMeta?.targetValue ?? goal.objetivo
  const targetDays =
    typeof rawTarget === 'number' && Number.isFinite(rawTarget) && rawTarget > 0
      ? Math.max(Math.round(rawTarget), totalDays)
      : spanDays
  const percent = Math.min(100, Math.round((totalDays / targetDays) * 100))
  const categoryTier = shareCategoryFromTotalDays(totalDays)

  const sortedYms = [...monthsMap.keys()].sort()
  const allGrids: ShareMonthGrid[] = []
  for (const ym of sortedYms) {
    const parsed = parseYm(ym)
    if (!parsed) continue
    const days = monthsMap.get(ym) ?? []
    allGrids.push(buildMonthGrid(parsed.year, parsed.monthIndex0, days, now))
  }

  const MAX_VISIBLE_MONTHS = 4
  const hiddenMonthsCount = Math.max(0, allGrids.length - MAX_VISIBLE_MONTHS)
  const visibleMonths =
    hiddenMonthsCount > 0 ? allGrids.slice(-MAX_VISIBLE_MONTHS) : allGrids

  const headline =
    current >= MIN_SHARE_DAYS
      ? `¡${current} días seguidos!`
      : `¡${totalDays} días logrados!`

  return {
    kind: 'full',
    headline,
    badge: categoryTier,
    categoryTier,
    goalTitle: goal.title,
    dateRangeLabel: formatCrossMonthRange(firstMs, lastMs),
    year,
    monthIndex0,
    daysAchieved: totalDays,
    daysSkipped,
    daysInPeriod: spanDays,
    currentStreak: current,
    bestStreak: best,
    percent,
    cells: visibleMonths[visibleMonths.length - 1]?.cells ?? [],
    months: visibleMonths,
    hiddenMonthsCount,
    skippedLabel:
      daysSkipped === 0 ? 'Perfecto' : `${daysSkipped} de ${spanDays}`,
    streakLabel:
      current >= best && current > 0
        ? '¡Tu mejor racha!'
        : best > current
          ? `Mejor: ${best}`
          : 'Sigue así',
    percentLabel: `${totalDays} de ${targetDays} días`,
  }
}

function buildStatsForMonth(
  goal: MockGoalRow,
  year: number,
  monthIndex0: number,
  now = new Date(),
): ShareAchievementStats | null {
  const completed = getCompletedDaysForMonth(goal, year, monthIndex0)
  if (completed.length < MIN_SHARE_DAYS) return null

  const { allDateMs, allDateSet } = collectGoalHistory(goal, year, monthIndex0)
  const monthGrid = buildMonthGrid(year, monthIndex0, completed, now)
  const until = monthGrid.cells.length
  const daysAchieved = completed.filter((d) => d >= 1 && d <= until).length
  const daysSkipped = Math.max(0, until - daysAchieved)
  const current = Math.max(
    computeCrossMonthCurrentStreak(allDateSet, now),
    computeStreak(year, monthIndex0, completed, now),
  )
  const best = Math.max(
    computeCrossMonthBestStreak(allDateMs),
    bestStreakInMonth(completed),
    current,
  )
  const percent = Math.min(100, Math.round((daysAchieved / until) * 100))
  const totalAll = Math.max(allDateMs.length, daysAchieved)
  const categoryTier = shareCategoryFromTotalDays(totalAll)
  const monthCap = MONTH_LONG[monthIndex0]
  const dim = daysInMonth(year, monthIndex0)

  return {
    kind: 'month',
    headline:
      daysAchieved >= dim ? `¡${monthCap} completado!` : `¡${monthCap} en marcha!`,
    badge: categoryTier,
    categoryTier,
    goalTitle: goal.title,
    dateRangeLabel: formatShareDateRange(1, until, monthIndex0, year),
    year,
    monthIndex0,
    daysAchieved,
    daysSkipped,
    daysInPeriod: until,
    currentStreak: current,
    bestStreak: best,
    percent,
    cells: monthGrid.cells,
    months: [monthGrid],
    hiddenMonthsCount: 0,
    skippedLabel: daysSkipped === 0 ? 'Perfecto' : `${daysSkipped} de ${until}`,
    streakLabel:
      current >= best && current > 0
        ? '¡Tu mejor racha!'
        : best > current
          ? `Mejor: ${best}`
          : 'Sigue así',
    percentLabel: `${daysAchieved} de ${until} días`,
  }
}

export function buildShareStats(
  goal: MockGoalRow,
  kind: ShareMilestoneKind,
  year: number,
  monthIndex0: number,
  now = new Date(),
): ShareAchievementStats | null {
  if (kind === 'month') return buildStatsForMonth(goal, year, monthIndex0, now)
  return buildStatsForFullGoal(goal, year, monthIndex0, now)
}

/** Hitos disponibles para esta meta (mínimo 7 días totales). */
export function availableMilestones(
  goal: MockGoalRow,
  year: number,
  monthIndex0: number,
  now = new Date(),
): ShareMilestoneKind[] {
  const full = buildStatsForFullGoal(goal, year, monthIndex0, now)
  if (!full) return []
  const out: ShareMilestoneKind[] = ['full']
  if (full.months.length >= 2 && buildStatsForMonth(goal, year, monthIndex0, now)) {
    out.push('month')
  }
  return out
}

/**
 * Detecta si al marcar `day` se cruzó un umbral de racha (7/15/30).
 */
export function detectStreakMilestoneCrossed(
  completedDaysBefore: number[],
  completedDaysAfter: number[],
  year: number,
  monthIndex0: number,
  now = new Date(),
): ShareMilestoneKind | null {
  const before = computeStreak(year, monthIndex0, completedDaysBefore, now)
  const after = computeStreak(year, monthIndex0, completedDaysAfter, now)
  for (const n of [...MILESTONE_STREAKS].reverse()) {
    if (before < n && after >= n) {
      return n === 7 ? 'streak_7' : n === 15 ? 'streak_15' : 'streak_30'
    }
  }
  const dim = daysInMonth(year, monthIndex0)
  const beforeCount = completedDaysBefore.filter((d) => d >= 1 && d <= dim).length
  const afterCount = completedDaysAfter.filter((d) => d >= 1 && d <= dim).length
  if (beforeCount < dim && afterCount >= dim) return 'month'
  return null
}

export function defaultMilestone(
  goal: MockGoalRow,
  year: number,
  monthIndex0: number,
  preferred?: ShareMilestoneKind,
): ShareMilestoneKind | null {
  const available = availableMilestones(goal, year, monthIndex0)
  if (available.length === 0) return null
  if (preferred && available.includes(preferred)) return preferred
  return available[0]
}

export function shareStorageKey(
  goalId: string,
  kind: ShareMilestoneKind,
  year: number,
  monthIndex0: number,
) {
  return `bloomora:share-seen:${goalId}:${kind}:${monthKey(year, monthIndex0)}`
}
