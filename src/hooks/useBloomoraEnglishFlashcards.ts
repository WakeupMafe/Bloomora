import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import {
  countFlashcardsEnglish,
  deleteFlashcardEnglish,
  insertFlashcardEnglish,
  insertFlashcardsEnglishBatch,
  listFlashcardsEnglish,
  listFlashcardsEnglishCategories,
  updateFlashcardEnglish,
  type FlashcardEnglishRow,
} from '@/services/supabase/flashcardsEnglishRepo'
import { requireExistingProfileByCedula } from '@/services/supabase/profilesRepo'
import { requireSupabase } from '@/services/supabase/typedClient'
import {
  buildCategorySummaries,
  type CategorySummary,
} from '@/features/flashcards/groupFlashcardsByCategory'
import { resolveVerbForms } from '@/features/flashcards/verbFormsCodec'
import { QUICK_FLASHCARD_PLACEHOLDER_IMAGE } from '@/types/englishFlashcard'
import type { EnglishFlashcard, EnglishFlashcardInput } from '@/types/englishFlashcard'

const QUERY_KEY = 'flashcards-english'
const FLASHCARDS_STALE_MS = 5 * 60_000

function rowToFlashcard(r: FlashcardEnglishRow): EnglishFlashcard {
  const category = r.category
  const entryModeFromCol =
    r.entry_mode === 'quick' || r.entry_mode === 'full' ? r.entry_mode : null
  // Legacy: solo el placeholder de borrador rápido implica modo quick si no hay columna.
  const quickByLegacyImage =
    !entryModeFromCol && r.image_url === QUICK_FLASHCARD_PLACEHOLDER_IMAGE
  const entryMode = entryModeFromCol ?? (quickByLegacyImage ? 'quick' : 'full')
  const isQuickDraft =
    entryMode === 'full'
      ? false
      : r.is_quick_draft === true || (!entryModeFromCol && quickByLegacyImage)

  return {
    id: String(r.id),
    englishWord: r.english_word,
    verbForms: resolveVerbForms(r.english_word, category),
    pronunciation: r.pronunciation,
    shortMeaning: r.short_meaning,
    spanishMeaning: r.spanish_meaning,
    exampleEnglish: r.example_english,
    exampleSpanish: r.example_spanish,
    imageUrl: r.image_url,
    category: r.category,
    entryMode,
    isQuickDraft,
    createdAt: r.created_at,
    updatedAt: r.updated_at,
  }
}

export function useBloomoraEnglishFlashcards(cedula: string | null) {
  return useQuery({
    queryKey: [QUERY_KEY, cedula],
    enabled: !!cedula,
    staleTime: FLASHCARDS_STALE_MS,
    queryFn: async (): Promise<EnglishFlashcard[]> => {
      const sb = requireSupabase()
      await requireExistingProfileByCedula(sb, cedula!)
      const rows = await listFlashcardsEnglish(sb, cedula!)
      return rows.map(rowToFlashcard)
    },
  })
}

export type EnglishFlashcardsDashboardData = {
  count: number
  categories: CategorySummary[]
}

export function useBloomoraEnglishFlashcardsDashboard(cedula: string | null) {
  return useQuery({
    queryKey: [QUERY_KEY, 'dashboard', cedula],
    enabled: !!cedula,
    staleTime: FLASHCARDS_STALE_MS,
    queryFn: async (): Promise<EnglishFlashcardsDashboardData> => {
      const sb = requireSupabase()
      await requireExistingProfileByCedula(sb, cedula!)
      const [categoryRows, count] = await Promise.all([
        listFlashcardsEnglishCategories(sb, cedula!),
        countFlashcardsEnglish(sb, cedula!),
      ])
      return {
        count,
        categories: buildCategorySummaries(categoryRows),
      }
    },
  })
}

export function useEnglishFlashcardMutations(cedula: string | null) {
  const qc = useQueryClient()

  const invalidate = () => {
    void qc.invalidateQueries({ queryKey: [QUERY_KEY, cedula] })
    void qc.invalidateQueries({ queryKey: [QUERY_KEY, 'dashboard', cedula] })
  }

  const insertMut = useMutation({
    mutationFn: async (input: EnglishFlashcardInput) => {
      if (!cedula) throw new Error('Sin sesión')
      return insertFlashcardEnglish(requireSupabase(), cedula, input)
    },
    onSuccess: invalidate,
  })

  const insertBatchMut = useMutation({
    mutationFn: async (inputs: EnglishFlashcardInput[]) => {
      if (!cedula) throw new Error('Sin sesión')
      return insertFlashcardsEnglishBatch(requireSupabase(), cedula, inputs)
    },
    onSuccess: invalidate,
  })

  const updateMut = useMutation({
    mutationFn: async ({
      id,
      input,
    }: {
      id: string
      input: EnglishFlashcardInput
    }) => {
      if (!cedula) throw new Error('Sin sesión')
      await updateFlashcardEnglish(
        requireSupabase(),
        Number(id),
        cedula,
        input,
      )
    },
    onSuccess: invalidate,
  })

  const deleteMut = useMutation({
    mutationFn: async (id: string) => {
      if (!cedula) throw new Error('Sin sesión')
      await deleteFlashcardEnglish(requireSupabase(), Number(id), cedula)
    },
    onSuccess: invalidate,
  })

  return { insertMut, insertBatchMut, updateMut, deleteMut }
}
