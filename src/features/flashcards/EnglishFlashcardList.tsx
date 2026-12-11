import { useDeferredValue, useEffect, useMemo, useState } from "react";
import { BloomoraConfirmDialog } from "@/components/ui/BloomoraConfirmDialog";
import { EnglishFlashcardToolbar } from "@/features/flashcards/EnglishFlashcardToolbar";
import { FlashcardCategoryPack } from "@/features/flashcards/FlashcardCategoryPack";
import { FlashcardDeckReview } from "@/features/flashcards/FlashcardDeckReview";
import { useFlashcardErrorMarks } from "@/features/flashcards/flashcardErrorMarks";
import {
  buildCategoryPacks,
  type CategoryPack,
} from "@/features/flashcards/groupFlashcardsByCategory";
import { englishSearchText } from "@/features/flashcards/verbFormsCodec";
import type { EnglishFlashcard } from "@/types/englishFlashcard";

type EnglishFlashcardListProps = {
  cards: EnglishFlashcard[];
  search: string;
  categoryFilter: string;
  autoReviewCategory?: string | null;
  onAutoReviewHandled?: () => void;
  reviewModalOpen?: boolean;
  onCloseReviewModal?: () => void;
  onSearchChange: (v: string) => void;
  onCategoryFilterChange: (v: string) => void;
  onEdit: (card: EnglishFlashcard) => void;
  deleteTarget: EnglishFlashcard | null;
  deletePending: boolean;
  onRequestDelete: (card: EnglishFlashcard) => void;
  onCancelDelete: () => void;
  onConfirmDelete: () => void;
};

export function EnglishFlashcardList({
  cards,
  search,
  categoryFilter,
  autoReviewCategory,
  onAutoReviewHandled,
  reviewModalOpen = false,
  onCloseReviewModal,
  onSearchChange,
  onCategoryFilterChange,
  onEdit,
  deleteTarget,
  deletePending,
  onRequestDelete,
  onCancelDelete,
  onConfirmDelete,
}: EnglishFlashcardListProps) {
  const [favorites, setFavorites] = useState<Set<string>>(() => new Set());
  const [expandedPacks, setExpandedPacks] = useState<Set<string>>(
    () => new Set(),
  );
  const [reviewPack, setReviewPack] = useState<CategoryPack | null>(null);
  const deferredSearch = useDeferredValue(search);
  const { ofCards, pruneTo, clear } = useFlashcardErrorMarks();

  const allReviewPack = useMemo<CategoryPack>(
    () => ({
      key: "__all__",
      category: null,
      label: "Todas las flashcards",
      cards: buildCategoryPacks(cards).flatMap((pack) => pack.cards),
    }),
    [cards],
  );

  const errorReviewPack = useMemo<CategoryPack>(
    () => ({
      key: "__errors__",
      category: null,
      label: "Mis errores",
      cards: ofCards(allReviewPack.cards),
    }),
    [allReviewPack, ofCards],
  );

  const filtered = useMemo(() => {
    const q = deferredSearch.trim().toLowerCase();
    return cards.filter((c) => {
      if (categoryFilter && (c.category ?? "") !== categoryFilter) return false;
      if (!q) return true;
      const en = englishSearchText(c.englishWord, c.category).toLowerCase();
      return en.includes(q) || c.spanishMeaning.toLowerCase().includes(q);
    });
  }, [cards, deferredSearch, categoryFilter]);

  const packs = useMemo(() => buildCategoryPacks(filtered), [filtered]);

  useEffect(() => {
    if (categoryFilter) {
      setExpandedPacks((prev) => {
        const next = new Set(prev);
        next.add(categoryFilter);
        return next;
      });
      return;
    }
    if (packs.length === 1) {
      setExpandedPacks(new Set([packs[0]!.key]));
    }
  }, [categoryFilter, packs]);

  useEffect(() => {
    if (!autoReviewCategory) return;
    const pack = buildCategoryPacks(cards).find(
      (p) => p.key === autoReviewCategory,
    );
    if (pack) {
      setReviewPack(pack);
      setExpandedPacks((prev) => {
        const next = new Set(prev);
        next.add(pack.key);
        return next;
      });
    }
    onAutoReviewHandled?.();
  }, [autoReviewCategory, cards, onAutoReviewHandled]);

  useEffect(() => {
    if (cards.length === 0) return;
    pruneTo(cards.map((card) => card.id));
  }, [cards, pruneTo]);

  const togglePack = (key: string) => {
    setExpandedPacks((prev) => {
      const next = new Set(prev);
      if (next.has(key)) next.delete(key);
      else next.add(key);
      return next;
    });
  };

  const toggleFavorite = (id: string) => {
    setFavorites((prev) => {
      const next = new Set(prev);
      if (next.has(id)) next.delete(id);
      else next.add(id);
      return next;
    });
  };

  return (
    <div className="flex min-w-0 flex-col gap-4">
      <EnglishFlashcardToolbar
        search={search}
        categoryFilter={categoryFilter}
        onSearchChange={onSearchChange}
        onCategoryFilterChange={onCategoryFilterChange}
      />

      {packs.length === 0 ? (
        <div className="rounded-[22px] bg-[color:var(--bloomora-surface-1)] px-6 py-12 text-center shadow-bloomora-card ring-1 ring-[color:var(--bloomora-border)]">
          <p
            className="text-base font-bold text-[color:var(--bloomora-text)]"
            style={{ fontFamily: "Poppins, sans-serif" }}
          >
            {cards.length === 0
              ? "Aún no tienes flashcards"
              : "Ninguna coincide con tu búsqueda"}
          </p>
          <p className="mt-2 text-sm text-[color:var(--bloomora-text-muted)]">
            {cards.length === 0
              ? "Pulsa «Nueva palabra» para crear la primera."
              : "Prueba otro término o cambia el filtro de categoría."}
          </p>
        </div>
      ) : (
        <ul className="flex list-none flex-col gap-5 p-0">
          {packs.map((pack) => (
            <FlashcardCategoryPack
              key={pack.key}
              pack={pack}
              expanded={expandedPacks.has(pack.key)}
              onToggle={() => togglePack(pack.key)}
              onStartReview={() => setReviewPack(pack)}
              favorites={favorites}
              onToggleFavorite={toggleFavorite}
              onEdit={onEdit}
              onDelete={onRequestDelete}
            />
          ))}
        </ul>
      )}

      {reviewPack ? (
        <FlashcardDeckReview
          cards={reviewPack.cards}
          packLabel={reviewPack.label}
          category={reviewPack.category}
          onClose={() => setReviewPack(null)}
        />
      ) : null}

      {reviewModalOpen && cards.length > 0 ? (
        <div
          className="fixed inset-0 z-[10085] flex items-end justify-center bg-black/40 p-0 backdrop-blur-[2px] sm:items-center sm:p-4"
          role="dialog"
          aria-modal="true"
          aria-labelledby="flashcard-review-modal-title"
          onMouseDown={(e) => {
            if (e.target === e.currentTarget) onCloseReviewModal?.();
          }}
        >
          <div className="w-full max-w-md rounded-t-[24px] bg-[color:var(--bloomora-surface-1)] p-5 text-[color:var(--bloomora-text)] shadow-2xl ring-1 ring-[color:var(--bloomora-border)] sm:rounded-[24px]">
            <div className="flex items-start justify-between gap-3">
              <div>
                <h2
                  id="flashcard-review-modal-title"
                  className="text-lg font-bold tracking-tight"
                  style={{ fontFamily: "Poppins, sans-serif" }}
                >
                  Repasar mazo
                </h2>
                <p className="mt-0.5 text-xs text-[color:var(--bloomora-text-muted)]">
                  ¿Con qué tarjetas quieres practicar?
                </p>
              </div>
              <button
                type="button"
                onClick={() => onCloseReviewModal?.()}
                aria-label="Cerrar"
                className="grid size-8 shrink-0 place-items-center rounded-full bg-[color:var(--bloomora-surface-2)] text-sm font-bold text-[color:var(--bloomora-text-muted)] transition hover:bg-[color:var(--bloomora-surface-3)]"
              >
                ✕
              </button>
            </div>

            <div className="mt-4 flex flex-col gap-2.5">
              <button
                type="button"
                onClick={() => {
                  onCloseReviewModal?.();
                  setReviewPack(allReviewPack);
                }}
                className="flex w-full items-center justify-between gap-3 rounded-[18px] bg-[color:var(--bloomora-accent-bg)] p-4 text-left text-[color:var(--bloomora-accent-on)] shadow-sm transition hover:brightness-110"
              >
                <div className="min-w-0">
                  <p className="text-sm font-bold">Repasar todas</p>
                  <p className="mt-0.5 text-xs opacity-80">
                    Mazo completo con tus {cards.length} palabras
                  </p>
                </div>
                <span className="shrink-0 rounded-full bg-white/15 px-2.5 py-1 text-[11px] font-bold">
                  {cards.length} →
                </span>
              </button>

              <button
                type="button"
                disabled={errorReviewPack.cards.length === 0}
                onClick={() => {
                  onCloseReviewModal?.();
                  setReviewPack(errorReviewPack);
                }}
                className="flex w-full items-center justify-between gap-3 rounded-[18px] bg-[color:var(--bloomora-surface-2)] p-4 text-left text-[color:var(--bloomora-text)] ring-1 ring-[color:var(--bloomora-border)] transition hover:bg-[color:var(--bloomora-surface-3)] disabled:cursor-not-allowed disabled:opacity-45"
              >
                <div className="min-w-0">
                  <p className="text-sm font-bold">Mis errores</p>
                  <p className="mt-0.5 text-xs text-[color:var(--bloomora-text-muted)]">
                    {errorReviewPack.cards.length > 0
                      ? "Refuerza las palabras marcadas para repasar"
                      : "Aún no tienes palabras marcadas como error"}
                  </p>
                </div>
                <span className="shrink-0 rounded-full bg-[color:var(--bloomora-surface-1)] px-2.5 py-1 text-[11px] font-bold text-[color:var(--bloomora-text-muted)] ring-1 ring-[color:var(--bloomora-border)]">
                  {errorReviewPack.cards.length} →
                </span>
              </button>
            </div>

            {errorReviewPack.cards.length > 0 ? (
              <div className="mt-3 flex justify-end">
                <button
                  type="button"
                  onClick={() => {
                    clear();
                    onCloseReviewModal?.();
                  }}
                  className="text-xs font-semibold text-[color:var(--bloomora-text-muted)] underline-offset-2 hover:text-[color:var(--bloomora-text)] hover:underline"
                >
                  Quitar marcas de error
                </button>
              </div>
            ) : null}
          </div>
        </div>
      ) : null}

      <BloomoraConfirmDialog
        open={!!deleteTarget}
        title="¿Eliminar esta flashcard?"
        description={
          deleteTarget
            ? `Se borrará «${deleteTarget.englishWord.split("|")[0]}» de tu vocabulario.`
            : undefined
        }
        confirmLabel="Eliminar"
        tone="danger"
        isPending={deletePending}
        onConfirm={onConfirmDelete}
        onCancel={onCancelDelete}
      />
    </div>
  );
}
