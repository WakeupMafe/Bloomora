import type { MockGoalRow } from '@/data/dashboardMock'
import { goalIconFor, type GoalLineIconName } from '@/features/goals/GoalLineIcon'
import {
  CATEGORY_MEASURE_OPTIONS,
  CHECK_MEASURE,
  goalDateKey,
  markCaption,
  markCompliance,
} from '@/features/goals/goalMeasure'
import { daysInMonth, getCompletedDaysForMonth } from '@/features/goals/goalTrackerUtils'
import {
  getCompletedCellStyle,
  getTrackerSwatch,
  type TrackerSwatch,
} from '@/features/goals/trackerColorPalette'
import { isBloomoraNativeApp } from '@/lib/nativePlatform'
import {
  DEFAULT_AUTO_DARK,
  DEFAULT_AUTO_LIGHT,
  isDarkThemeId,
  readStoredThemePreference,
  resolveEffectiveThemeId,
  THEME_CHROME,
  THEME_PALETTES,
  type AppThemeId,
} from '@/theme/bloomoraAppThemes'

/** b18 · Widgets de metas en la pantalla de inicio (plugin nativo `BloomoraWidget`). */

export type GoalWidgetSize = 'compact' | 'medium'
export type GoalWidgetThemeMode = 'follow' | 'light' | 'dark'
export type GoalWidgetViewMode = 'streak' | 'percent'

/** Colores `#RRGGBB` ya resueltos: el widget nativo no lee variables CSS. */
export type GoalWidgetTone = {
  surface: string
  border: string
  text: string
  muted: string
  accent: string
  cell: string
  cellBorder: string
  futureBorder: string
  futureText: string
}

export type GoalWidgetTheme = {
  themeId: AppThemeId
  mode: 'light' | 'dark'
  active: GoalWidgetTone
  light: GoalWidgetTone
  dark: GoalWidgetTone
}

type TrackerTone = { fill: string; border: string; text: string }

export type GoalWidgetDay = {
  day: number
  done: boolean
  future: boolean
  /** Porcentaje real sin tope; `null` si el día no está cumplido. */
  percent: number | null
}

export type GoalWidgetSnapshot = {
  goalId: string
  title: string
  icon: GoalLineIconName
  tracker: { light: TrackerTone; dark: TrackerTone }
  year: number
  /** 1–12 */
  month: number
  daysInMonth: number
  today: number
  streak: number
  /** Último día (`YYYY-MM-DD`) en que la racha sigue viva sin marcar más. Vacío = no caduca. */
  streakValidThrough: string
  doneCount: number
  todaySummary: string
  days: GoalWidgetDay[]
}

export type GoalWidgetPinConfig = {
  size: GoalWidgetSize
  themeMode: GoalWidgetThemeMode
  viewMode: GoalWidgetViewMode
}

type Rgba = { r: number; g: number; b: number; a: number }

function parseColor(value: string): Rgba {
  const rgba = /^rgba?\(([^)]+)\)$/i.exec(value.trim())
  if (rgba) {
    const [r = 0, g = 0, b = 0, a = 1] = rgba[1]!.split(',').map(Number)
    return { r, g, b, a }
  }
  const n = Number.parseInt(value.trim().slice(1), 16)
  return { r: (n >> 16) & 255, g: (n >> 8) & 255, b: n & 255, a: 1 }
}

/** Pinta `top` sobre `base` con la opacidad dada y devuelve `#RRGGBB`. */
function blend(top: string, base: string, opacity = 1): string {
  const t = parseColor(top)
  const b = parseColor(base)
  const alpha = t.a * opacity
  return `#${[
    [t.r, b.r],
    [t.g, b.g],
    [t.b, b.b],
  ]
    .map(([over, under]) =>
      Math.round(over! * alpha + under! * (1 - alpha))
        .toString(16)
        .padStart(2, '0'),
    )
    .join('')}`
}

const PALETTE_PREFIX = '--color-bloomora-'

/** Valor final de una variable del tema, siguiendo sus `var(--…)`. */
function themeColor(themeId: AppThemeId, name: string): string {
  const value = name.startsWith(PALETTE_PREFIX)
    ? (THEME_PALETTES[themeId] as Record<string, string>)[name.slice(PALETTE_PREFIX.length)]
    : THEME_CHROME[themeId][name]
  const ref = /^var\((--[\w-]+)\)$/.exec(value ?? '')
  return ref ? themeColor(themeId, ref[1]!) : (value ?? '#000000')
}

function widgetTone(themeId: AppThemeId): GoalWidgetTone {
  const surface = themeColor(themeId, '--bloomora-surface-1')
  const flat = (name: string, opacity?: number) =>
    blend(themeColor(themeId, name), surface, opacity)
  return {
    surface: flat('--bloomora-surface-1'),
    border: flat('--bloomora-border'),
    text: flat('--bloomora-text'),
    muted: flat('--bloomora-text-muted'),
    accent: flat('--bloomora-accent'),
    cell: flat('--bloomora-day-bg'),
    cellBorder: flat('--bloomora-day-border'),
    futureBorder: flat('--bloomora-text-muted', 0.5),
    futureText: flat('--bloomora-day-locked-fg'),
  }
}

/** Tema efectivo de Bloomora, más el claro y el oscuro que le corresponden. */
export function buildGoalWidgetTheme(): GoalWidgetTheme {
  const pref = readStoredThemePreference() ?? {
    kind: 'fixed' as const,
    themeId: DEFAULT_AUTO_LIGHT,
  }
  const themeId = resolveEffectiveThemeId(pref)
  const dark = isDarkThemeId(themeId)
  const lightId = pref.kind === 'auto' ? pref.lightId : dark ? DEFAULT_AUTO_LIGHT : themeId
  const darkId = pref.kind === 'auto' ? pref.darkId : dark ? themeId : DEFAULT_AUTO_DARK
  return {
    themeId,
    mode: dark ? 'dark' : 'light',
    active: widgetTone(themeId),
    light: widgetTone(lightId),
    dark: widgetTone(darkId),
  }
}

function trackerTones(swatch: TrackerSwatch): GoalWidgetSnapshot['tracker'] {
  const text = String(getCompletedCellStyle(swatch).color)
  return {
    light: { fill: swatch.to, border: blend('#000000', swatch.to, 0.14), text },
    dark: { fill: swatch.to, border: blend('#ffffff', swatch.to, 0.2), text },
  }
}

/** Ícono de línea de la meta según cómo se mide o su categoría (sin emoji). */
function goalWidgetIcon(goal: MockGoalRow): GoalLineIconName {
  const measure = goal.measure ?? CHECK_MEASURE
  if (measure.kind === 'check') return goalIconFor(goal.categoria)
  const option = CATEGORY_MEASURE_OPTIONS[goal.categoria].find(
    (item) =>
      item.kind === measure.kind &&
      (measure.kind === 'macros' || item.units.includes(measure.unit ?? '')),
  )
  return goalIconFor(goal.categoria, option?.id)
}

function titleWithoutEmoji(title: string): string {
  const clean = title.replace(
    /^(?:\p{Extended_Pictographic}|\p{Emoji_Modifier}|\u200d|\ufe0f|\s)+/u,
    '',
  )
  return clean.trim() || title.trim()
}

function streakValidThrough(goal: MockGoalRow, now: Date): string {
  if (goal.frecuencia !== 'diario' || goal.streak <= 0) return ''
  const todayDone = getCompletedDaysForMonth(
    goal,
    now.getFullYear(),
    now.getMonth(),
  ).includes(now.getDate())
  const limit = new Date(now.getFullYear(), now.getMonth(), now.getDate() + (todayDone ? 1 : 0))
  return goalDateKey(limit.getFullYear(), limit.getMonth(), limit.getDate())
}

/** Foto del mes actual de la meta, lista para dibujarse sin la app abierta. */
export function buildGoalWidgetSnapshot(
  goal: MockGoalRow,
  now: Date = new Date(),
): GoalWidgetSnapshot {
  const year = now.getFullYear()
  const monthIndex0 = now.getMonth()
  const today = now.getDate()
  const dim = daysInMonth(year, monthIndex0)
  const measure = goal.measure ?? CHECK_MEASURE
  const completed = new Set(getCompletedDaysForMonth(goal, year, monthIndex0))

  const days = Array.from({ length: dim }, (_, index): GoalWidgetDay => {
    const day = index + 1
    const done = completed.has(day)
    /* markCompliance no tiene tope: 11000 / 10000 = 110. Sin cantidad registrada, cumplido = 100. */
    const compliance = markCompliance(
      measure,
      goal.dayValues?.[goalDateKey(year, monthIndex0, day)],
    )
    return {
      day,
      done,
      future: day > today,
      percent: done ? (compliance.hasValue ? Math.round(compliance.percent) : 100) : null,
    }
  })

  const todayEntry = days[today - 1]!
  const todayValue = goal.dayValues?.[goalDateKey(year, monthIndex0, today)]
  const todaySummary =
    measure.kind === 'amount' && todayValue?.amount != null
      ? markCaption(measure, todayValue)
      : !todayEntry.done
        ? 'Pendiente hoy'
        : measure.kind === 'macros'
          ? `${todayEntry.percent}% hoy`
          : 'Cumplido hoy'

  return {
    goalId: goal.id,
    title: titleWithoutEmoji(goal.title),
    icon: goalWidgetIcon(goal),
    tracker: trackerTones(getTrackerSwatch(goal.trackerColorId, goal.accent)),
    year,
    month: monthIndex0 + 1,
    daysInMonth: dim,
    today,
    streak: goal.streak,
    streakValidThrough: streakValidThrough(goal, now),
    doneCount: days.filter((item) => item.done).length,
    todaySummary,
    days,
  }
}

type WidgetBridge = {
  nativePromise?: (
    plugin: string,
    method: string,
    options?: Record<string, unknown>,
  ) => Promise<unknown>
}

function callWidgetPlugin(method: string, options: Record<string, unknown>): Promise<unknown> {
  const cap = (window as unknown as { Capacitor?: WidgetBridge }).Capacitor
  if (!isBloomoraNativeApp() || !cap?.nativePromise) {
    return Promise.reject(new Error('Widgets no disponibles'))
  }
  return cap.nativePromise('BloomoraWidget', method, options)
}

/** Actualiza los widgets anclados de la meta. Silencioso: nunca lanza ni avisa. */
export async function syncGoalWidgetSnapshot(goal: MockGoalRow | null | undefined): Promise<void> {
  if (!goal || !isBloomoraNativeApp()) return
  try {
    await callWidgetPlugin('syncGoalWidgetSnapshot', {
      goalId: goal.id,
      snapshot: buildGoalWidgetSnapshot(goal),
      theme: buildGoalWidgetTheme(),
    })
  } catch {
    /* APK sin el plugin o launcher sin widgets */
  }
}

let themeSyncStarted = false

/**
 * Reenvía el tema a los widgets cada vez que Bloomora lo aplica (perfil, automático día/noche).
 * Se instala una sola vez por sesión.
 */
export function startGoalWidgetThemeSync(): void {
  if (themeSyncStarted || !isBloomoraNativeApp()) return
  themeSyncStarted = true
  let lastSent = ''
  const send = () => {
    const theme = buildGoalWidgetTheme()
    const serialized = JSON.stringify(theme)
    if (serialized === lastSent) return
    lastSent = serialized
    void callWidgetPlugin('syncGoalWidgetSnapshot', { theme }).catch(() => undefined)
  }
  send()
  new MutationObserver(send).observe(document.documentElement, {
    attributes: true,
    attributeFilter: ['data-bloomora-theme-id'],
  })
}

/**
 * Pide anclar el widget. `supported: true` = Android mostró su confirmación;
 * `false` = hay que agregarlo desde el menú de widgets del celular.
 */
export async function requestPinGoalWidget(
  goal: MockGoalRow,
  config: GoalWidgetPinConfig,
): Promise<{ supported: boolean }> {
  const result = (await callWidgetPlugin('requestPinGoalWidget', {
    goalId: goal.id,
    snapshot: buildGoalWidgetSnapshot(goal),
    theme: buildGoalWidgetTheme(),
    ...config,
  })) as { supported?: boolean } | null
  return { supported: result?.supported === true }
}
