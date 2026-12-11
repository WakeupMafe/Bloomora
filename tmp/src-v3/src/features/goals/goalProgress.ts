/**
 * Progreso de metas: fuente única de verdad (cliente).
 *
 * Por qué el cliente: el tablero ya carga todas las marcas (goal_day_marks) y
 * los registros (progress_logs) de cada meta, y así dashboard, vista general y
 * tracker llaman a la MISMA función. Las columnas current_value,
 * percent_display, progress_label y status de `goals` quedan como caché
 * legada: NO se usan para pintar progreso (status solo se lee para 'paused').
 *
 * Ejemplos (hoy = 2026-12-04, Bogotá):
 * - habit_daily, target 30, inicio 2026-11-20, 15 marcas entre 20-nov y 4-dic
 *   → "15 de 30 días", 50 %, activa (no se reinicia en diciembre).
 * - weekly_frequency 'weekly:3', 2 marcas de lunes a hoy → "2 de 3 esta semana".
 * - target_quantity 200 páginas, registros 20 + 30 → "50 de 200 páginas", 25 %.
 * - time_accumulated 20 horas, registros 2 + 4 → "6 de 20 horas", 30 %.
 */

export type GoalKind =
  | 'habit_daily'
  | 'weekly_frequency'
  | 'target_quantity'
  | 'time_accumulated'

export type GoalProgressStatus = 'activa' | 'completada' | 'vencida'

export type GoalEstado = 'Activa' | 'Pausada' | 'Completada' | 'Vencida'

/** Un registro de cantidad (progress_logs): fecha YYYY-MM-DD y cantidad. */
export type GoalProgressLog = { date: string; amount: number }

/** Datos de la meta que necesita el cálculo (salen de la fila `goals`). */
export type GoalProgressMeta = {
  goalType: string | null
  frequency: string | null
  unit: string | null
  targetValue: number | null
  startDate: string | null
  endDate: string | null
  /** Texto viejo tipo "0 / 30 dias"; solo para sacar el objetivo si falta target_value. */
  legacyLabel: string | null
  logs: GoalProgressLog[]
}

export type GoalProgressResult = {
  kind: GoalKind
  progress: number
  target: number
  percent: number
  unit: string
  label: string
  status: GoalProgressStatus
  currentStreak: number
  bestStreak: number
  /** Total: días marcados (hábitos) o suma de cantidades (objetivo/tiempo). */
  total: number
  /** Días marcados en toda la historia. */
  markedDays: number
  /** Fin efectivo (end_date, o inicio + duración − 1 en hábitos diarios). */
  endDate: string | null
}

export type GoalProgressUi = {
  progreso: number
  objetivo: number
  percent: number
  label: string
  streak: number
  bestStreak: number
  streakLabel: string
  totalMarkedDays: number
  endDate: string | null
  status: GoalProgressStatus
}

const DAY_MS = 86_400_000
const YMD = /^\d{4}-\d{2}-\d{2}$/
const LEADING_EMOJI =
  /^((?:\p{Extended_Pictographic}|\p{Emoji_Presentation})\uFE0F?(?:\u200D(?:\p{Extended_Pictographic}|\p{Emoji_Presentation})\uFE0F?)*)\s+/u

/** Fecha (YYYY-MM-DD) en America/Bogota. */
export function bogotaYmd(date: Date = new Date()): string {
  return new Intl.DateTimeFormat('en-CA', {
    timeZone: 'America/Bogota',
    year: 'numeric',
    month: '2-digit',
    day: '2-digit',
  }).format(date)
}

function ymdToUtc(ymd: string): number {
  const [y, m, d] = ymd.split('-').map(Number)
  return Date.UTC(y, m - 1, d)
}

function utcToYmd(ms: number): string {
  return new Date(ms).toISOString().slice(0, 10)
}

export function addDaysYmd(ymd: string, days: number): string {
  return utcToYmd(ymdToUtc(ymd) + days * DAY_MS)
}

/** Lunes (YYYY-MM-DD) de la semana lunes-domingo que contiene `ymd`. */
export function mondayOfYmd(ymd: string): string {
  const ms = ymdToUtc(ymd)
  const dow = (new Date(ms).getUTCDay() + 6) % 7
  return utcToYmd(ms - dow * DAY_MS)
}

/** `{ 'YYYY-MM': [días] }` → fechas YYYY-MM-DD válidas, únicas y ordenadas. */
export function markedDatesFromMonths(
  byMonth: Record<string, number[]> | undefined,
): string[] {
  if (!byMonth) return []
  const out = new Set<string>()
  for (const [ym, days] of Object.entries(byMonth)) {
    if (!/^\d{4}-\d{2}$/.test(ym)) continue
    for (const day of days) {
      if (!Number.isInteger(day) || day < 1 || day > 31) continue
      const ymd = `${ym}-${String(day).padStart(2, '0')}`
      if (utcToYmd(ymdToUtc(ymd)) === ymd) out.add(ymd)
    }
  }
  return [...out].sort()
}

/** Separa el emoji inicial de un título viejo ("💪 Ir al Gym"). */
export function splitLeadingEmoji(title: string): { emoji: string | null; name: string } {
  const match = title.match(LEADING_EMOJI)
  if (!match) return { emoji: null, name: title }
  return { emoji: match[1], name: title.slice(match[0].length).trim() || title }
}

export function goalKindFrom(
  goalType: string | null,
  frequency: string | null,
  unit: string | null,
): GoalKind {
  if (frequency?.trim().startsWith('weekly')) return 'weekly_frequency'
  if (goalType === 'habit') return 'habit_daily'
  if (unit?.trim().toLowerCase() === 'horas') return 'time_accumulated'
  return 'target_quantity'
}

function positive(n: number | null | undefined): number | null {
  if (n == null) return null
  const v = Number(n)
  return Number.isFinite(v) && v > 0 ? v : null
}

function legacyTarget(label: string | null): number | null {
  const m = label ? /\/\s*(\d+(?:[.,]\d+)?)/.exec(label) : null
  return m ? positive(Number(m[1].replace(',', '.'))) : null
}

function weeklyTimes(frequency: string | null): number | null {
  const m = frequency ? /^weekly:(\d+)$/.exec(frequency.trim()) : null
  return m ? positive(Number(m[1])) : null
}

function formatAmount(n: number): string {
  return Number.isInteger(n)
    ? String(n)
    : n.toLocaleString('es-CO', { maximumFractionDigits: 2 })
}

/** Racha diaria: termina hoy, o ayer si hoy no está marcado. */
function dailyStreaks(dates: string[], today: string): { current: number; best: number } {
  const set = new Set(dates)
  let anchor = set.has(today) ? today : addDaysYmd(today, -1)
  let current = 0
  while (set.has(anchor)) {
    current++
    anchor = addDaysYmd(anchor, -1)
  }
  let best = 0
  let run = 0
  let prev: string | null = null
  for (const d of [...set].sort()) {
    run = prev && addDaysYmd(prev, 1) === d ? run + 1 : 1
    if (run > best) best = run
    prev = d
  }
  return { current, best: Math.max(best, current) }
}

/** Racha semanal: semanas (lunes-domingo) seguidas con al menos `times` marcas. */
function weeklyStreaks(
  dates: string[],
  times: number,
  today: string,
): { current: number; best: number; thisWeek: number } {
  const perWeek = new Map<string, number>()
  for (const d of dates) {
    const w = mondayOfYmd(d)
    perWeek.set(w, (perWeek.get(w) ?? 0) + 1)
  }
  const met = (w: string) => (perWeek.get(w) ?? 0) >= times
  const thisWeekKey = mondayOfYmd(today)
  let anchor = met(thisWeekKey) ? thisWeekKey : addDaysYmd(thisWeekKey, -7)
  let current = 0
  while (met(anchor)) {
    current++
    anchor = addDaysYmd(anchor, -7)
  }
  let best = 0
  let run = 0
  let prev: string | null = null
  for (const w of [...perWeek.keys()].filter(met).sort()) {
    run = prev && addDaysYmd(prev, 7) === w ? run + 1 : 1
    if (run > best) best = run
    prev = w
  }
  return {
    current,
    best: Math.max(best, current),
    thisWeek: perWeek.get(thisWeekKey) ?? 0,
  }
}

function finish(r: Omit<GoalProgressResult, 'percent'>): GoalProgressResult {
  const percent =
    r.target > 0
      ? Math.min(100, Math.max(0, Math.round((r.progress / r.target) * 100)))
      : 0
  return { ...r, percent }
}

export function computeGoalProgress(
  meta: GoalProgressMeta,
  markedDates: string[],
  today: string = bogotaYmd(),
): GoalProgressResult {
  const kind = goalKindFrom(meta.goalType, meta.frequency, meta.unit)
  const marks = [...new Set(markedDates.filter((d) => YMD.test(d)))].sort()
  const isPast = (end: string | null) => !!end && today > end

  if (kind === 'habit_daily') {
    const target = Math.max(
      1,
      Math.round(positive(meta.targetValue) ?? legacyTarget(meta.legacyLabel) ?? 30),
    )
    const start = meta.startDate
    const end = meta.endDate ?? (start ? addDaysYmd(start, target - 1) : null)
    const progress = marks.filter(
      (d) => (!start || d >= start) && (!end || d <= end),
    ).length
    const streaks = dailyStreaks(marks, today)
    return finish({
      kind,
      progress,
      target,
      unit: 'días',
      label: `${progress} de ${target} ${target === 1 ? 'día' : 'días'}`,
      status: progress >= target ? 'completada' : isPast(end) ? 'vencida' : 'activa',
      currentStreak: streaks.current,
      bestStreak: streaks.best,
      total: marks.length,
      markedDays: marks.length,
      endDate: end,
    })
  }

  if (kind === 'weekly_frequency') {
    const times = Math.max(
      1,
      Math.round(
        positive(meta.targetValue) ??
          weeklyTimes(meta.frequency) ??
          legacyTarget(meta.legacyLabel) ??
          3,
      ),
    )
    const weeks = weeklyStreaks(marks, times, today)
    const progress = weeks.thisWeek
    return finish({
      kind,
      progress,
      target: times,
      unit: 'veces',
      label: `${progress} de ${times} esta semana`,
      status: isPast(meta.endDate)
        ? 'vencida'
        : progress >= times
          ? 'completada'
          : 'activa',
      currentStreak: weeks.current,
      bestStreak: weeks.best,
      total: marks.length,
      markedDays: marks.length,
      endDate: meta.endDate,
    })
  }

  const unit =
    kind === 'time_accumulated' ? 'horas' : meta.unit?.trim() || 'unidades'
  const target = positive(meta.targetValue) ?? legacyTarget(meta.legacyLabel) ?? 100
  const sum = meta.logs.reduce((acc, log) => acc + (Number(log.amount) || 0), 0)
  const progress = Math.round(sum * 100) / 100
  const activeDays = [
    ...new Set([
      ...marks,
      ...meta.logs.map((log) => log.date).filter((d) => YMD.test(d)),
    ]),
  ].sort()
  const streaks = dailyStreaks(activeDays, today)
  return finish({
    kind,
    progress,
    target,
    unit,
    label: `${formatAmount(progress)} de ${formatAmount(target)} ${unit}`,
    status: progress >= target ? 'completada' : isPast(meta.endDate) ? 'vencida' : 'activa',
    currentStreak: streaks.current,
    bestStreak: streaks.best,
    total: progress,
    markedDays: marks.length,
    endDate: meta.endDate,
  })
}

function streakText(n: number, kind: GoalKind): string {
  if (kind === 'weekly_frequency') {
    return `${n} ${n === 1 ? 'semana seguida' : 'semanas seguidas'}`
  }
  return `${n} ${n === 1 ? 'día seguido' : 'días seguidos'}`
}

/** Campos de UI de una meta. Dashboard, vista general y tracker usan SOLO esto. */
export function goalProgressUiFields(
  meta: GoalProgressMeta,
  completedDaysByMonth: Record<string, number[]> | undefined,
  today: string = bogotaYmd(),
): GoalProgressUi {
  const r = computeGoalProgress(meta, markedDatesFromMonths(completedDaysByMonth), today)
  return {
    progreso: r.progress,
    objetivo: r.target,
    percent: r.percent,
    label: r.label,
    streak: r.currentStreak,
    bestStreak: r.bestStreak,
    streakLabel: streakText(r.currentStreak, r.kind),
    totalMarkedDays: r.markedDays,
    endDate: r.endDate,
    status: r.status,
  }
}

export function goalEstado(
  dbStatus: string | null | undefined,
  status: GoalProgressStatus,
): GoalEstado {
  if (dbStatus === 'paused') return 'Pausada'
  if (status === 'completada') return 'Completada'
  if (status === 'vencida') return 'Vencida'
  return 'Activa'
}
