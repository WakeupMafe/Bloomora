export type ShareFormat = 'story' | 'post'
export type ShareStyle = 'fondo' | 'foto'

/** Hitos compartibles según el kit visual. */
export type ShareMilestoneKind =
  | 'full'
  | 'streak_7'
  | 'streak_15'
  | 'streak_30'
  | 'month'

export type ShareDayCell = {
  day: number
  done: boolean
}

export type ShareMonthGrid = {
  yearMonth: string
  label: string
  shortLabel: string
  doneCount: number
  cells: ShareDayCell[]
}

export type ShareAchievementStats = {
  kind: ShareMilestoneKind
  /** Título corto del hito, ej. "¡26 días seguidos!" */
  headline: string
  /** Badge corto, ej. "Categoría Master" */
  badge: string
  /** Categoría según días totales logrados */
  categoryTier: string
  goalTitle: string
  /** Rango legible, ej. "14 nov – 9 dic 2026" */
  dateRangeLabel: string
  year: number
  monthIndex0: number
  daysAchieved: number
  daysSkipped: number
  daysInPeriod: number
  currentStreak: number
  bestStreak: number
  percent: number
  cells: ShareDayCell[]
  /** Meses con progreso para renderizar el tracker completo */
  months: ShareMonthGrid[]
  /** Meses anteriores omitidos si la meta supera 4 meses activos */
  hiddenMonthsCount: number
  skippedLabel: string
  streakLabel: string
  percentLabel: string
}

export const SHARE_EXPORT_SIZE: Record<
  ShareFormat,
  { width: number; height: number; label: string }
> = {
  story: { width: 1080, height: 1920, label: 'Historia 9:16' },
  post: { width: 1080, height: 1350, label: 'Publicación 4:5' },
}

export const MILESTONE_STREAKS = [7, 15, 30] as const
export const MIN_SHARE_DAYS = 7
