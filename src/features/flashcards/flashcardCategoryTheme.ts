import type { FlashcardCategory } from '@/features/flashcards/flashcardCategories'

export type FlashcardCategoryTheme = {
  badge: string
  badgeClass: string
  accentText: string
  speakerClass: string
  verbBoxClass: string
  footerPillClass: string
  editBtnClass: string
}

/** Estilos con tokens del tema: se adaptan a temas claros, oscuros y de hombre. */
const TOKEN_STYLES = {
  badgeClass:
    'bg-[color:var(--bloomora-surface-3)] text-[color:var(--bloomora-accent)] ring-1 ring-[color:var(--bloomora-border)]',
  accentText: 'text-[color:var(--bloomora-text)]',
  speakerClass:
    'text-[color:var(--bloomora-accent)] hover:bg-[color:var(--bloomora-surface-3)]',
  verbBoxClass:
    'bg-[color:var(--bloomora-surface-2)] ring-[color:var(--bloomora-border)]',
  footerPillClass:
    'bg-[color:var(--bloomora-surface-3)] text-[color:var(--bloomora-accent)] ring-[color:var(--bloomora-border)]',
  editBtnClass:
    'bg-[color:var(--bloomora-surface-3)] text-[color:var(--bloomora-accent)] hover:bg-[color:var(--bloomora-surface-2)]',
} as const

const THEMES: Record<FlashcardCategory, FlashcardCategoryTheme> = {
  Adjectives: { badge: 'ADJECTIVE', ...TOKEN_STYLES },
  Adverb: { badge: 'ADVERB', ...TOKEN_STYLES },
  Noun: { badge: 'NOUN', ...TOKEN_STYLES },
  Preposition: { badge: 'PREPOSITION', ...TOKEN_STYLES },
  Verbs: { badge: 'VERB', ...TOKEN_STYLES },
  Idioms: { badge: 'IDIOM', ...TOKEN_STYLES },
  'Phrasal verb': { badge: 'PHRASAL', ...TOKEN_STYLES },
  Expresiones: { badge: 'EXPRESSION', ...TOKEN_STYLES },
  Grammar: { badge: 'GRAMMAR', ...TOKEN_STYLES },
}

const DEFAULT_THEME: FlashcardCategoryTheme = {
  badge: 'WORD',
  ...TOKEN_STYLES,
}

export function getCategoryTheme(
  category: string | null | undefined,
): FlashcardCategoryTheme {
  if (!category) return DEFAULT_THEME
  return THEMES[category as FlashcardCategory] ?? DEFAULT_THEME
}
