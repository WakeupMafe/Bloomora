import { useMemo, useState } from 'react'
import { Button } from '@/components/ui/Button'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import { EnglishFlashcardQuickForm } from '@/features/flashcards/EnglishFlashcardQuickForm'
import { FlashcardDeckCard } from '@/features/flashcards/FlashcardDeckCard'
import { getCategoryTheme } from '@/features/flashcards/flashcardCategoryTheme'
import {
  evaluateQuickFlashcardQuota,
  quickQuotaMessage,
} from '@/features/flashcards/flashcardQuickMode'
import {
  buildCategoryPacks,
  itemCountLabel,
} from '@/features/flashcards/groupFlashcardsByCategory'
import { useFlashcardsPip } from '@/features/flashcards/pip/FlashcardsPipContext'
import { shuffleCards } from '@/features/flashcards/shuffleCards'
import {
  useBloomoraEnglishFlashcards,
  useEnglishFlashcardMutations,
} from '@/hooks/useBloomoraEnglishFlashcards'
import { messageFromSupabaseError } from '@/lib/supabaseError'
import { cn } from '@/utils/cn'

export function FlashcardsPipContent() {
  const { tab, setTab } = useFlashcardsPip()
  const { cedula } = useUserPhone()
  const { data: cards = [], isLoading } = useBloomoraEnglishFlashcards(cedula)
  const { insertMut } = useEnglishFlashcardMutations(cedula)
  const packs = useMemo(() => buildCategoryPacks(cards), [cards])
  const quota = useMemo(() => evaluateQuickFlashcardQuota(cards), [cards])

  const [reviewKey, setReviewKey] = useState<string | null>(null)
  const [reviewOrder, setReviewOrder] = useState<string[]>([])
  const [index, setIndex] = useState(0)
  const [flipped, setFlipped] = useState(false)
  const [formKey, setFormKey] = useState(0)
  const [savedMsg, setSavedMsg] = useState('')
  const [errorMsg, setErrorMsg] = useState('')

  const reviewPack = packs.find((p) => p.key === reviewKey) ?? null
  // Conserva el orden barajado al refrescar los datos; las tarjetas nuevas van al final.
  const reviewCards = useMemo(() => {
    if (!reviewPack) return []
    const position = new Map(reviewOrder.map((id, i) => [id, i]))
    const rank = (id: string) => position.get(id) ?? reviewOrder.length
    return [...reviewPack.cards].sort((a, b) => rank(a.id) - rank(b.id))
  }, [reviewPack, reviewOrder])
  const card = reviewCards[index] ?? null

  const goTo = (next: number) => {
    if (!reviewPack) return
    const total = reviewCards.length
    setIndex((next + total) % total)
    setFlipped(false)
  }

  return (
    <div className="flex h-dvh flex-col gap-3 bg-bloomora-snow p-3">
      <div className="flex shrink-0 gap-2">
        {(['decks', 'add'] as const).map((id) => (
          <button
            key={id}
            type="button"
            onClick={() => setTab(id)}
            className={cn(
              'inline-flex h-9 flex-1 items-center justify-center rounded-pill px-3 text-sm font-semibold transition',
              tab === id
                ? 'bg-bloomora-blush text-bloomora-deep'
                : 'text-bloomora-violet hover:bg-bloomora-mist/80',
            )}
          >
            {id === 'decks' ? 'Mazos' : 'Agregar palabra'}
          </button>
        ))}
      </div>

      <div className="min-h-0 flex-1 overflow-y-auto">
        {tab === 'decks' && !reviewPack ? (
          isLoading ? (
            <p className="text-sm text-bloomora-text-muted">Cargando…</p>
          ) : packs.length === 0 ? (
            <p className="text-sm text-bloomora-text-muted">Aún no tienes flashcards.</p>
          ) : (
            <ul className="grid gap-2">
              {packs.map((pack) => (
                <li key={pack.key}>
                  <button
                    type="button"
                    onClick={() => {
                      setReviewKey(pack.key)
                      setReviewOrder(shuffleCards(pack.cards.map((c) => c.id)))
                      setIndex(0)
                      setFlipped(false)
                    }}
                    className="flex w-full items-center justify-between rounded-2xl bg-white/80 px-4 py-3 text-left ring-1 ring-bloomora-line/35 transition hover:bg-white"
                  >
                    <span className="text-sm font-bold text-bloomora-deep">{pack.label}</span>
                    <span className="text-xs text-bloomora-text-muted">
                      {itemCountLabel(pack.cards.length)}
                    </span>
                  </button>
                </li>
              ))}
            </ul>
          )
        ) : null}

        {tab === 'decks' && reviewPack && card ? (
          <div className="flex flex-col gap-3">
            <div className="flex items-center justify-between">
              <Button variant="ghost" size="sm" onClick={() => setReviewKey(null)}>
                ← Mazos
              </Button>
              <span className="text-xs font-semibold text-bloomora-violet">
                {reviewPack.label} · {index + 1}/{reviewCards.length}
              </span>
            </div>
            <div className="h-[280px]">
              <FlashcardDeckCard
                card={card}
                theme={getCategoryTheme(card.category ?? reviewPack.category)}
                flipped={flipped}
                onFlip={() => setFlipped((f) => !f)}
              />
            </div>
            <div className="mt-5 flex gap-2 px-3 pb-5">
              <Button variant="secondary" size="sm" fullWidth onClick={() => goTo(index - 1)}>
                Anterior
              </Button>
              <Button variant="primary" size="sm" fullWidth onClick={() => goTo(index + 1)}>
                Siguiente
              </Button>
            </div>
          </div>
        ) : null}

        {tab === 'add' ? (
          <div className="flex flex-col gap-3">
            {savedMsg ? (
              <p className="rounded-xl bg-bloomora-lavender-50 px-3 py-2 text-sm font-semibold text-bloomora-violet">
                {savedMsg}
              </p>
            ) : null}
            {errorMsg ? (
              <p className="rounded-xl bg-red-50 px-3 py-2 text-sm text-red-700">{errorMsg}</p>
            ) : null}
            {quota.canCreate ? (
              <EnglishFlashcardQuickForm
                key={formKey}
                isPending={insertMut.isPending}
                remainingToday={Math.max(0, quota.limit - quota.usedToday)}
                onCancel={() => setTab('decks')}
                onSave={(input) => {
                  setErrorMsg('')
                  insertMut.mutate(input, {
                    onSuccess: () => {
                      setSavedMsg('¡Palabra guardada!')
                      setFormKey((k) => k + 1)
                      window.setTimeout(() => setSavedMsg(''), 2500)
                    },
                    onError: (err) => setErrorMsg(messageFromSupabaseError(err)),
                  })
                }}
              />
            ) : (
              <p className="text-sm text-bloomora-text-muted">{quickQuotaMessage(quota)}</p>
            )}
          </div>
        ) : null}
      </div>
    </div>
  )
}
