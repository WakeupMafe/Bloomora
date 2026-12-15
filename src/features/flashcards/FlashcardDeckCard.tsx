import { useCallback, useEffect, useRef, useState } from "react";
import { FlashcardImageFrame } from "@/features/flashcards/FlashcardImageFrame";
import {
  isGrammarCategory,
  isVerbsCategory,
} from "@/features/flashcards/flashcardCategories";
import type { FlashcardCategoryTheme } from "@/features/flashcards/flashcardCategoryTheme";
import { FlashcardRichTextContent } from "@/features/flashcards/FlashcardRichTextContent";
import { SparkleIcon, SpeakerIcon } from "@/features/flashcards/FlashcardIcons";
import { speakEnglishWord } from "@/features/flashcards/speakEnglishWord";
import { VerbFormsDisplay } from "@/features/flashcards/VerbFormsDisplay";
import {
  primaryEnglishDisplay,
  resolveVerbForms,
} from "@/features/flashcards/verbFormsCodec";
import type { EnglishFlashcard } from "@/types/englishFlashcard";
import { cn } from "@/utils/cn";

type FlashcardDeckCardProps = {
  card: EnglishFlashcard;
  theme: FlashcardCategoryTheme;
  flipped: boolean;
  onFlip: () => void;
};

function capitalizeWord(w: string): string {
  if (!w) return w;
  return w.charAt(0).toUpperCase() + w.slice(1);
}

export function FlashcardDeckCard({
  card,
  theme,
  flipped,
  onFlip,
}: FlashcardDeckCardProps) {
  const title = capitalizeWord(
    primaryEnglishDisplay(card.englishWord, card.category),
  );
  const verbForms =
    isVerbsCategory(card.category) && card.verbForms
      ? card.verbForms
      : resolveVerbForms(card.englishWord, card.category);
  const showVerbs = verbForms && (verbForms.v1 || verbForms.v2 || verbForms.v3);
  const isGrammar = isGrammarCategory(card.category);
  const grammarExplanation = isGrammar ? card.shortMeaning?.trim() : null;

  const [speaking, setSpeaking] = useState(false);
  const speakingTimer = useRef<ReturnType<typeof setTimeout> | null>(null);
  useEffect(
    () => () => {
      if (speakingTimer.current) clearTimeout(speakingTimer.current);
    },
    [],
  );

  const speak = useCallback(() => {
    speakEnglishWord(primaryEnglishDisplay(card.englishWord, card.category));
    setSpeaking(true);
    if (speakingTimer.current) clearTimeout(speakingTimer.current);
    speakingTimer.current = setTimeout(() => setSpeaking(false), 1200);
  }, [card.category, card.englishWord]);

  return (
    <button
      type="button"
      onClick={onFlip}
      className={cn(
        "flashcard-deck-flip group relative !h-auto w-full min-h-[min(68dvh,28rem)] max-h-[min(78dvh,28rem)]",
        isGrammar ? "text-left" : "text-center",
        flipped && "flashcard-deck-flip--flipped",
      )}
      aria-label={
        flipped ? "Ver frente de la carta" : "Ver reverso de la carta"
      }
    >
      <div className="flashcard-deck-flip-inner relative !h-auto w-full min-h-[min(68dvh,28rem)]">
        <div className="flashcard-deck-face relative flex min-h-[min(68dvh,28rem)] max-h-[min(78dvh,28rem)] w-full flex-col overflow-hidden rounded-[1.35rem] bg-[color:var(--bloomora-surface-1)] text-[color:var(--bloomora-text)] shadow-[0_12px_40px_-8px_rgba(91,74,140,0.22)] ring-1 ring-[color:var(--bloomora-border)]">
          <FlashcardImageFrame
            src={card.imageUrl}
            size="deck"
            variant="deck"
            priority
            className="shrink-0"
          />
          <div
            className={cn(
              "flex min-h-0 flex-1 flex-col px-5 pb-5 pt-4",
              !isGrammar && "items-center",
            )}
          >
            <div
              className={cn(
                "flex min-h-0 w-full flex-1 flex-col overflow-y-auto",
                !isGrammar && "items-center",
              )}
            >
              <span
                className={cn(
                  "inline-flex w-fit rounded-full px-2.5 py-0.5 text-[10px] font-bold tracking-wide",
                  theme.badgeClass,
                  !isGrammar && "mx-auto",
                )}
              >
                {theme.badge}
              </span>
              <h3
                className={cn(
                  "mt-2 text-[clamp(1.5rem,1.2rem+1vw,1.85rem)] font-bold leading-tight",
                  theme.accentText,
                  !isGrammar && "max-w-md",
                )}
              >
                {title}
              </h3>
              <div
                className={cn(
                  "mt-2 flex flex-wrap items-center gap-2",
                  !isGrammar && "justify-center",
                )}
              >
                {card.pronunciation ? (
                  <span className="text-sm text-bloomora-text-muted">
                    {card.pronunciation}
                  </span>
                ) : null}
                <span
                  role="button"
                  aria-label="Escuchar pronunciación"
                  aria-pressed={speaking}
                  onClick={(e) => {
                    e.stopPropagation();
                    speak();
                  }}
                  onKeyDown={(e) => e.stopPropagation()}
                  className={cn(
                    "bloomora-speaker-btn inline-flex size-[37px] items-center justify-center rounded-full",
                    theme.speakerClass,
                    speaking && "bloomora-speaker-btn--speaking",
                  )}
                >
                  <SpeakerIcon />
                </span>
              </div>
              {!isGrammar && card.shortMeaning ? (
                <div className="mt-3 w-full max-w-md">
                  <p className="text-[10px] font-bold uppercase tracking-wide text-bloomora-violet/80">
                    Pista
                  </p>
                  <p className="mt-1 text-sm font-semibold text-bloomora-violet">
                    {card.shortMeaning}
                  </p>
                </div>
              ) : null}
            </div>
            <p className="mt-auto shrink-0 pt-4 text-center text-xs font-semibold text-bloomora-text-muted/80">
              Toca la carta para ver el significado
            </p>
          </div>
        </div>

        <div className="flashcard-deck-face flashcard-deck-face--back absolute inset-0 flex flex-col overflow-hidden rounded-[1.35rem] bg-[color:var(--bloomora-surface-1)] text-[color:var(--bloomora-text)] shadow-[0_12px_40px_-8px_rgba(91,74,140,0.22)] ring-1 ring-[color:var(--bloomora-border)]">
          <div className="flex min-h-0 flex-1 flex-col overflow-y-auto px-5 py-5">
            <div
              className={cn(
                "flex flex-1 flex-col",
                isGrammar
                  ? "text-left"
                  : "items-center justify-center text-center",
              )}
            >
              <span
                className={cn(
                  "inline-flex w-fit rounded-full px-2.5 py-0.5 text-[10px] font-bold tracking-wide",
                  theme.badgeClass,
                  !isGrammar && "mx-auto",
                )}
              >
                Reverso
              </span>
              <p
                className={cn(
                  "mt-3 text-[clamp(1.35rem,1.1rem+1vw,1.65rem)] font-bold leading-snug",
                  theme.accentText,
                  !isGrammar && "max-w-md",
                )}
              >
                {card.spanishMeaning}
              </p>

              {grammarExplanation ? (
                <div
                  className={cn(
                    "mt-4 w-full rounded-2xl px-3.5 py-3 text-left ring-1",
                    theme.verbBoxClass,
                  )}
                >
                  <p className="text-[10px] font-bold uppercase tracking-wide text-[color:var(--bloomora-accent)]">
                    Explicación
                  </p>
                  <FlashcardRichTextContent
                    html={grammarExplanation}
                    className="mt-1.5 text-sm leading-relaxed text-bloomora-deep/90"
                  />
                </div>
              ) : null}

              {!isGrammar && card.exampleEnglish ? (
                <p className="mt-3 max-w-md text-sm italic text-bloomora-text-muted">
                  &ldquo;{card.exampleEnglish}&rdquo;
                </p>
              ) : null}

              {!isGrammar && card.exampleSpanish ? (
                <p className="mt-1 max-w-md text-sm text-bloomora-text-muted/90">
                  {card.exampleSpanish}
                </p>
              ) : null}

              {isGrammar && card.exampleEnglish ? (
                <p className="mt-3 text-sm italic text-bloomora-text-muted">
                  &ldquo;{card.exampleEnglish}&rdquo;
                </p>
              ) : null}

              {isGrammar && card.exampleSpanish ? (
                <p className="mt-1 text-sm text-bloomora-text-muted/90">
                  {card.exampleSpanish}
                </p>
              ) : null}

              {showVerbs ? (
                <div className="mt-4 w-full min-w-0">
                  <VerbFormsDisplay
                    forms={verbForms}
                    boxClassName={theme.verbBoxClass}
                  />
                </div>
              ) : null}
            </div>

            <p className="mt-auto flex shrink-0 items-center justify-center gap-2 pt-4 text-xs font-semibold text-bloomora-text-muted/80">
              <SparkleIcon className="text-amber-400" />
              Toca para volver al frente
            </p>
          </div>
        </div>
      </div>
    </button>
  );
}
