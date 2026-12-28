/** C11: categorías de meta y cómo se mide cada día (cumplí, cantidad o macros). */

export const GOAL_CATEGORIAS = [
  'Ejercicio',
  'Alimentación',
  'Estudio',
  'Salud y bienestar',
  'Productividad',
  'Finanzas',
  'Otra',
] as const

export type GoalCategoria = (typeof GOAL_CATEGORIAS)[number]

export const GOAL_CATEGORIA_HINTS: Record<GoalCategoria, string> = {
  Ejercicio: 'Correr, gym, caminar, yoga',
  'Alimentación': 'Dieta, calorías, macros',
  Estudio: 'Leer, cursos, idiomas',
  'Salud y bienestar': 'Agua, sueño, meditación',
  Productividad: 'Trabajo, enfoque, orden',
  Finanzas: 'Ahorro y gastos',
  Otra: 'Lo que tú quieras',
}

export function normalizeCategoria(raw: string | null | undefined): GoalCategoria {
  const value = (raw ?? '').trim()
  if ((GOAL_CATEGORIAS as readonly string[]).includes(value)) {
    return value as GoalCategoria
  }
  const lower = value.toLowerCase()
  if (lower === 'salud' || lower === 'espiritual') return 'Salud y bienestar'
  if (lower === 'finanzas') return 'Finanzas'
  if (lower === 'productividad') return 'Productividad'
  return 'Otra'
}

function plain(text: string): string {
  return text
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
}

const CATEGORY_KEYWORDS: [GoalCategoria, RegExp][] = [
  [
    'Ejercicio',
    /(correr|trotar|caminar|caminata|gym|gimnasio|ejercicio|entren|bici|ciclismo|nadar|natacion|yoga|pilates|cardio|pesas|sentadilla|flexion|abdominal|crossfit|hiit|senderismo|tabata|deporte|running|spinning|zumba|pasos)/,
  ],
  [
    'Alimentación',
    /(dieta|comer|comida|caloria|kcal|proteina|macro|ayuno|verdura|fruta|azucar|cocinar|almuerzo|cena|desayuno|nutricion)/,
  ],
  [
    'Estudio',
    /(estudiar|estudio|leer|lectura|libro|ingles|idioma|curso|clase|examen|repasar|flashcard|tarjeta|pagina)/,
  ],
  [
    'Salud y bienestar',
    /(agua|dormir|sueno|meditar|meditacion|respirar|salud|vitamina|skincare|descansar|orar|oracion|biblia|gratitud)/,
  ],
  ['Finanzas', /(ahorr|dinero|plata|gasto|presupuesto|deuda|invertir|finanza|pesos)/],
  ['Productividad', /(trabajo|proyecto|productiv|pomodoro|enfoque|organizar|ordenar|planear)/],
]

/** Sugiere categoría por palabras del título. `null` si no reconoce nada. */
export function suggestCategoria(title: string): { categoria: GoalCategoria; word: string } | null {
  const text = plain(title)
  for (const [categoria, re] of CATEGORY_KEYWORDS) {
    const m = re.exec(text)
    if (m) return { categoria, word: m[0] }
  }
  return null
}

export type GoalMeasureKind = 'check' | 'amount' | 'macros'
export type GoalMeasureDirection = 'min' | 'max'

export const MACRO_KEYS = ['protein', 'carbs', 'fat'] as const
export type MacroKey = (typeof MACRO_KEYS)[number]
export type MacroValues = Partial<Record<MacroKey, number>>

export const MACRO_LABELS: Record<MacroKey, string> = {
  protein: 'Proteína',
  carbs: 'Carbohidratos',
  fat: 'Grasas',
}

export const MACRO_SHORT: Record<MacroKey, string> = {
  protein: 'P',
  carbs: 'C',
  fat: 'G',
}

export type GoalMeasure = {
  kind: GoalMeasureKind
  unit: string | null
  dailyTarget: number | null
  macroTargets: MacroValues | null
  direction: GoalMeasureDirection
}

/** Valores registrados en un día (goal_day_marks.amount / macro_amounts). */
export type GoalMarkValue = {
  amount: number | null
  macroAmounts: MacroValues | null
}

/** `true` si al marcar el día hay que pedir cantidad o macros. */
export function needsMeasure(goal: { measure?: GoalMeasure }): boolean {
  return goal.measure?.kind === 'amount' || goal.measure?.kind === 'macros'
}

export const CHECK_MEASURE: GoalMeasure = {
  kind: 'check',
  unit: null,
  dailyTarget: null,
  macroTargets: null,
  direction: 'min',
}

function toNumber(raw: unknown): number | null {
  if (raw == null || raw === '') return null
  const n = typeof raw === 'number' ? raw : Number(raw)
  return Number.isFinite(n) ? n : null
}

export function parseMacroValues(raw: unknown): MacroValues | null {
  if (!raw || typeof raw !== 'object' || Array.isArray(raw)) return null
  const src = raw as Record<string, unknown>
  const out: MacroValues = {}
  for (const key of MACRO_KEYS) {
    const n = toNumber(src[key])
    if (n != null) out[key] = n
  }
  return Object.keys(out).length > 0 ? out : null
}

export function parseMarkValue(amountRaw: unknown, macrosRaw: unknown): GoalMarkValue | null {
  const amount = toNumber(amountRaw)
  const macroAmounts = parseMacroValues(macrosRaw)
  if (amount == null && macroAmounts == null) return null
  return { amount, macroAmounts }
}

export function goalMeasureFromRow(row: {
  measure_kind?: string | null
  measure_unit?: string | null
  daily_target?: number | string | null
  macro_targets?: unknown
  measure_direction?: string | null
}): GoalMeasure {
  const kind: GoalMeasureKind =
    row.measure_kind === 'amount' || row.measure_kind === 'macros'
      ? row.measure_kind
      : 'check'
  if (kind === 'check') return CHECK_MEASURE
  return {
    kind,
    unit: row.measure_unit?.trim() || null,
    dailyTarget: toNumber(row.daily_target),
    macroTargets: parseMacroValues(row.macro_targets),
    direction: row.measure_direction === 'max' ? 'max' : 'min',
  }
}

export function goalDateKey(year: number, monthIndex0: number, day: number): string {
  return `${year}-${String(monthIndex0 + 1).padStart(2, '0')}-${String(day).padStart(2, '0')}`
}

export function todayDateKey(now = new Date()): string {
  return goalDateKey(now.getFullYear(), now.getMonth(), now.getDate())
}

const numberFormat = new Intl.NumberFormat('es-CO', { maximumFractionDigits: 2 })

export function formatMeasureNumber(n: number): string {
  return numberFormat.format(n)
}

export function activeMacroKeys(targets: MacroValues | null | undefined): MacroKey[] {
  if (!targets) return []
  return MACRO_KEYS.filter((key) => (targets[key] ?? 0) > 0)
}

/** Fracción 0–1 del día (la barra). En macros: promedio de los macros activos. */
export function markFraction(measure: GoalMeasure, value: GoalMarkValue | null | undefined): number {
  if (!value) return 0
  if (measure.kind === 'amount') {
    const target = measure.dailyTarget ?? 0
    if (target <= 0) return value.amount && value.amount > 0 ? 1 : 0
    return Math.min(1, Math.max(0, (value.amount ?? 0) / target))
  }
  if (measure.kind === 'macros') {
    const keys = activeMacroKeys(measure.macroTargets)
    if (keys.length === 0) return 0
    const sum = keys.reduce((acc, key) => {
      const target = measure.macroTargets?.[key] ?? 0
      const got = value.macroAmounts?.[key] ?? 0
      return acc + (target > 0 ? Math.min(1, got / target) : 0)
    }, 0)
    return sum / keys.length
  }
  return 1
}

export type MarkCompliance = {
  /** Porcentaje real, sin tope en 100 % (110 = 110 %). */
  percent: number
  /** `true` si hay cantidad o macros registrados. */
  hasValue: boolean
  /** Dirección `max` y se pasó el límite: no cuenta como logro. */
  exceeded: boolean
  /** Cumplió el objetivo (en `max`: se mantuvo dentro del límite). */
  met: boolean
}

function amountCompliance(
  amount: number,
  target: number,
  direction: GoalMeasureDirection,
): Pick<MarkCompliance, 'percent' | 'exceeded' | 'met'> {
  const percent = target > 0 ? (amount / target) * 100 : amount > 0 ? 100 : 0
  const exceeded = direction === 'max' && target > 0 && amount > target
  const met =
    direction === 'max' ? amount > 0 && !exceeded : percent >= 100
  return { percent, exceeded, met }
}

/**
 * Porcentaje real de cumplimiento, sin tope en 100 %.
 * Cantidad: `11000 / 10000 = 110`. Macros: promedio de los macros activos.
 * En dirección `max`, superar el límite marca `exceeded` y no `met`.
 */
export function markCompliance(
  measure: GoalMeasure,
  value: GoalMarkValue | null | undefined,
): MarkCompliance {
  if (!value) {
    return { percent: 0, hasValue: false, exceeded: false, met: false }
  }
  if (measure.kind === 'amount') {
    if (value.amount == null) {
      return { percent: 0, hasValue: false, exceeded: false, met: false }
    }
    const next = amountCompliance(
      value.amount,
      measure.dailyTarget ?? 0,
      measure.direction,
    )
    return { ...next, hasValue: true }
  }
  if (measure.kind === 'macros') {
    const keys = activeMacroKeys(measure.macroTargets)
    if (keys.length === 0 || !value.macroAmounts) {
      return { percent: 0, hasValue: false, exceeded: false, met: false }
    }
    let sum = 0
    let exceeded = false
    for (const key of keys) {
      const target = measure.macroTargets?.[key] ?? 0
      const got = value.macroAmounts[key] ?? 0
      const part = amountCompliance(got, target, measure.direction)
      sum += part.percent
      if (part.exceeded) exceeded = true
    }
    const percent = sum / keys.length
    const met =
      measure.direction === 'max' ? !exceeded && percent > 0 : percent >= 100
    return { percent, hasValue: true, exceeded, met }
  }
  return { percent: 100, hasValue: false, exceeded: false, met: true }
}

/** Cifra compacta para la gradilla: `10.2k`, `11k`, `850`. */
export function formatCompactMeasure(n: number): string {
  const sign = n < 0 ? '-' : ''
  const abs = Math.abs(n)
  const withSuffix = (value: number, suffix: string) => {
    const rounded = Math.round(value * 10) / 10
    const text = Number.isInteger(rounded) ? String(rounded) : rounded.toFixed(1)
    return `${sign}${text}${suffix}`
  }
  if (abs >= 1_000_000) return withSuffix(abs / 1_000_000, 'M')
  if (abs >= 1000) return withSuffix(abs / 1000, 'k')
  return `${sign}${formatMeasureNumber(abs)}`
}

/** Cantidad por encima del máximo (solo dirección «max»). 0 si no se pasó. */
export function overMaxBy(measure: GoalMeasure, value: GoalMarkValue | null | undefined): number {
  if (measure.kind !== 'amount' || measure.direction !== 'max') return 0
  const target = measure.dailyTarget ?? 0
  const amount = value?.amount ?? 0
  return target > 0 && amount > target ? amount - target : 0
}

/** Texto corto del día: «3 de 5 km hoy», «80 % hoy». */
export function markCaption(measure: GoalMeasure, value: GoalMarkValue | null | undefined): string {
  if (measure.kind === 'amount') {
    const target = measure.dailyTarget ?? 0
    const unit = measure.unit ?? ''
    return `${formatMeasureNumber(value?.amount ?? 0)} de ${formatMeasureNumber(target)} ${unit} hoy`.replace(
      /\s+/g,
      ' ',
    )
  }
  if (measure.kind === 'macros') {
    return `${Math.round(markFraction(measure, value) * 100)} % hoy`
  }
  return ''
}

/** Chips «P 90/120 g» para metas de macros. */
export function macroChips(
  measure: GoalMeasure,
  value: GoalMarkValue | null | undefined,
): { key: MacroKey; text: string }[] {
  if (measure.kind !== 'macros') return []
  return activeMacroKeys(measure.macroTargets).map((key) => ({
    key,
    text: `${MACRO_SHORT[key]} ${formatMeasureNumber(value?.macroAmounts?.[key] ?? 0)}/${formatMeasureNumber(
      measure.macroTargets?.[key] ?? 0,
    )} g`,
  }))
}

export type MeasureIconName =
  | 'check'
  | 'distance'
  | 'clock'
  | 'steps'
  | 'repeat'
  | 'flame'
  | 'macros'
  | 'book'
  | 'cards'
  | 'drop'
  | 'moon'
  | 'coin'
  | 'hash'

export type MeasureOption = {
  id: string
  kind: GoalMeasureKind
  label: string
  hint: string
  icon: MeasureIconName
  /** Unidades a elegir. Vacío + `freeUnit` = la escribe ella. */
  units: string[]
  freeUnit?: boolean
  /** Muestra «Meta a alcanzar» / «Máximo (no pasar)». */
  allowDirection?: boolean
}

const CHECK_OPTION: MeasureOption = {
  id: 'check',
  kind: 'check',
  label: 'Cumplí / no cumplí',
  hint: 'Marcas el día cuando lo hiciste',
  icon: 'check',
  units: [],
}

const FREE_AMOUNT: MeasureOption = {
  id: 'number',
  kind: 'amount',
  label: 'Un número al día',
  hint: 'Eliges la unidad que quieras',
  icon: 'hash',
  units: [],
  freeUnit: true,
}

export const CATEGORY_MEASURE_OPTIONS: Record<GoalCategoria, MeasureOption[]> = {
  Ejercicio: [
    CHECK_OPTION,
    { id: 'distance', kind: 'amount', label: 'Distancia', hint: 'Kilómetros o millas', icon: 'distance', units: ['km', 'millas'] },
    { id: 'time', kind: 'amount', label: 'Tiempo', hint: 'Minutos u horas', icon: 'clock', units: ['min', 'h'] },
    { id: 'steps', kind: 'amount', label: 'Pasos', hint: 'Pasos al día', icon: 'steps', units: ['pasos'] },
    { id: 'reps', kind: 'amount', label: 'Repeticiones', hint: 'Sentadillas, flexiones…', icon: 'repeat', units: ['repeticiones'] },
  ],
  'Alimentación': [
    { ...CHECK_OPTION, hint: 'Marcas el día si seguiste la dieta' },
    {
      id: 'kcal',
      kind: 'amount',
      label: 'Calorías al día',
      hint: 'Registras las kcal que consumiste',
      icon: 'flame',
      units: ['kcal'],
      allowDirection: true,
    },
    { id: 'macros', kind: 'macros', label: 'Macros al día', hint: 'Proteína, carbohidratos y grasas', icon: 'macros', units: ['g'] },
  ],
  Estudio: [
    CHECK_OPTION,
    { id: 'time', kind: 'amount', label: 'Tiempo', hint: 'Minutos u horas', icon: 'clock', units: ['min', 'h'] },
    { id: 'pages', kind: 'amount', label: 'Páginas', hint: 'Páginas leídas', icon: 'book', units: ['páginas'] },
    { id: 'cards', kind: 'amount', label: 'Tarjetas o ejercicios', hint: 'Flashcards, ejercicios', icon: 'cards', units: ['tarjetas', 'ejercicios'] },
  ],
  'Salud y bienestar': [
    CHECK_OPTION,
    { id: 'water', kind: 'amount', label: 'Agua', hint: 'Vasos o litros', icon: 'drop', units: ['vasos', 'litros'] },
    { id: 'sleep', kind: 'amount', label: 'Sueño', hint: 'Horas de sueño', icon: 'moon', units: ['horas'] },
    { id: 'minutes', kind: 'amount', label: 'Minutos', hint: 'Meditar, respirar, estirar', icon: 'clock', units: ['min'] },
  ],
  Productividad: [CHECK_OPTION, FREE_AMOUNT],
  Finanzas: [
    CHECK_OPTION,
    { id: 'money', kind: 'amount', label: 'Dinero ahorrado', hint: 'Pesos al día', icon: 'coin', units: ['$'] },
  ],
  Otra: [CHECK_OPTION, FREE_AMOUNT],
}

export const DEFAULT_DAILY_TARGET: Record<string, number> = {
  km: 5,
  millas: 3,
  min: 30,
  h: 1,
  pasos: 8000,
  repeticiones: 30,
  kcal: 1800,
  'páginas': 20,
  tarjetas: 20,
  ejercicios: 10,
  vasos: 8,
  litros: 2,
  horas: 8,
  $: 10000,
}

export const DEFAULT_MACRO_TARGETS: Record<MacroKey, number> = {
  protein: 120,
  carbs: 180,
  fat: 60,
}

/** «¿Cuánto hiciste hoy?» según la categoría. */
export function measureQuestion(categoria: GoalCategoria, measure: GoalMeasure): string {
  if (categoria === 'Alimentación' || measure.kind === 'macros') return '¿Cuánto consumiste hoy?'
  if (categoria === 'Finanzas') return '¿Cuánto ahorraste hoy?'
  if (categoria === 'Estudio') return '¿Cuánto estudiaste hoy?'
  return '¿Cuánto hiciste hoy?'
}

/** Nombre de la medida para subtítulos: «Macros al día», «Calorías al día». */
export function measureLabel(categoria: GoalCategoria, measure: GoalMeasure): string {
  if (measure.kind === 'check') return 'Cumplí / no cumplí'
  if (measure.kind === 'macros') return 'Macros al día'
  const options = CATEGORY_MEASURE_OPTIONS[categoria]
  const unit = measure.unit ?? ''
  const option = options.find((o) => o.kind === 'amount' && o.units.includes(unit))
  return option?.label ?? `${unit} al día`
}
