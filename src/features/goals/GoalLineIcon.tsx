import {
  CATEGORY_MEASURE_OPTIONS,
  type GoalCategoria,
  type MeasureIconName,
} from '@/features/goals/goalMeasure'

/** C11: íconos de línea (sin emoji) para categorías y medidas. */
export type GoalLineIconName =
  | MeasureIconName
  | 'run'
  | 'leaf'
  | 'heart'
  | 'bolt'
  | 'spark'
  | 'back'
  | 'arrow'

const PATHS: Record<GoalLineIconName, string> = {
  check: 'M20 6 9 17l-5-5',
  distance: 'M12 21s-6-5.3-6-10a6 6 0 0 1 12 0c0 4.7-6 10-6 10ZM12 13a2 2 0 1 0 0-4 2 2 0 0 0 0 4Z',
  clock: 'M12 21a9 9 0 1 0 0-18 9 9 0 0 0 0 18ZM12 7v5l3 2',
  steps: 'M8 3c1.7 0 2.5 2 2.5 4.5S9.7 12 8 12 5.5 10 5.5 7.5 6.3 3 8 3ZM6 15h4v2a2 2 0 0 1-4 0v-2ZM16 8c1.7 0 2.5 2 2.5 4.5S17.7 17 16 17s-2.5-2-2.5-4.5S14.3 8 16 8ZM14 20h4',
  repeat: 'M17 2l3 3-3 3M4 11V9a4 4 0 0 1 4-4h12M7 22l-3-3 3-3M20 13v2a4 4 0 0 1-4 4H4',
  flame: 'M12 22a6 6 0 0 0 6-6c0-4-3-6-4-10-2 2-3 4-3 6-1-1-2-2-2-4-2 2-3 5-3 8a6 6 0 0 0 6 6Z',
  macros: 'M12 3a9 9 0 1 0 9 9h-9V3ZM15 3.5A9 9 0 0 1 20.5 9H15V3.5Z',
  book: 'M4 5a2 2 0 0 1 2-2h13v16H6a2 2 0 0 0-2 2V5ZM4 19a2 2 0 0 1 2-2h13',
  cards: 'M7 7h11a2 2 0 0 1 2 2v9a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V9a2 2 0 0 1 2-2ZM8 4h10',
  drop: 'M12 3s6 6.5 6 11a6 6 0 0 1-12 0c0-4.5 6-11 6-11Z',
  moon: 'M20 14.5A8 8 0 0 1 9.5 4a8 8 0 1 0 10.5 10.5Z',
  coin: 'M12 21a9 9 0 1 0 0-18 9 9 0 0 0 0 18ZM15 9.5c-.5-1-1.6-1.5-3-1.5-1.7 0-3 .9-3 2s1.3 1.7 3 2 3 .9 3 2-1.3 2-3 2c-1.4 0-2.5-.5-3-1.5M12 6.5V8M12 16v1.5',
  hash: 'M5 9h14M5 15h14M10 4 8 20M16 4l-2 16',
  run: 'M14 5a2 2 0 1 0 0-4 2 2 0 0 0 0 4ZM7 22l3-6 3 2v4M6 12l3-4 4 1 3 4h3M10 16l-1-5',
  leaf: 'M5 21c0-9 5-15 15-16-1 10-7 15-15 16ZM5 21l8-8',
  heart: 'M12 20s-7-4.4-7-10a4 4 0 0 1 7-2.6A4 4 0 0 1 19 10c0 5.6-7 10-7 10Z',
  bolt: 'M13 2 4 14h7l-1 8 9-12h-7l1-8Z',
  spark: 'M12 3v4M12 17v4M3 12h4M17 12h4M6 6l2.5 2.5M15.5 15.5 18 18M18 6l-2.5 2.5M8.5 15.5 6 18',
  back: 'M15 18l-6-6 6-6',
  arrow: 'M9 6l6 6-6 6',
}

export const CATEGORY_ICON: Record<GoalCategoria, GoalLineIconName> = {
  Ejercicio: 'run',
  'Alimentación': 'leaf',
  Estudio: 'book',
  'Salud y bienestar': 'heart',
  Productividad: 'bolt',
  Finanzas: 'coin',
  Otra: 'spark',
}

/** Emoji propios de Bloomora (los de las metas antes de C11), por categoría. */
export const CATEGORY_EMOJI: Record<GoalCategoria, string> = {
  Ejercicio: '💪',
  'Alimentación': '🥦',
  Estudio: '📚',
  'Salud y bienestar': '🧘',
  Productividad: '🧠',
  Finanzas: '💰',
  Otra: '🌸',
}

/** Emoji más específico según cómo se mide la meta (id de MeasureOption). */
export const OPTION_EMOJI: Record<string, string> = {
  water: '💧',
  pages: '📚',
  macros: '🥦',
  kcal: '🔥',
  distance: '🏃',
  reps: '🏋️',
  minutes: '🧘',
  money: '💰',
}

export function goalEmojiFor(
  categoria: GoalCategoria | null,
  optionId?: string | null,
): string {
  return (
    (optionId ? OPTION_EMOJI[optionId] : undefined) ??
    (categoria ? CATEGORY_EMOJI[categoria] : '🌸')
  )
}

/** Ícono de línea según medida (si hay) o categoría. */
export function goalIconFor(
  categoria: GoalCategoria | null,
  optionId?: string | null,
): GoalLineIconName {
  if (categoria && optionId) {
    const option = CATEGORY_MEASURE_OPTIONS[categoria].find((o) => o.id === optionId)
    if (option) return option.icon
  }
  return categoria ? CATEGORY_ICON[categoria] : 'spark'
}

export function GoalLineIcon({
  name,
  className,
}: {
  name: GoalLineIconName
  className?: string
}) {
  return (
    <svg
      className={className}
      width="21"
      height="21"
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth="1.8"
      strokeLinecap="round"
      strokeLinejoin="round"
      aria-hidden
    >
      <path d={PATHS[name]} />
    </svg>
  )
}
