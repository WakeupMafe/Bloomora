import {
  QUICK_FLASHCARD_DAILY_LIMIT,
  type FlashcardCreateMode,
  type QuickFlashcardQuota,
} from "@/features/flashcards/flashcardQuickMode";
import { cn } from "@/utils/cn";

type FlashcardCreateModeBarProps = {
  mode: FlashcardCreateMode;
  onModeChange: (mode: FlashcardCreateMode) => void;
  quickQuota: QuickFlashcardQuota;
  onCreateFull: () => void;
  onCreateQuick: () => void;
  layout?: "stack" | "row";
};

export function FlashcardCreateModeBar({
  mode,
  onModeChange,
  quickQuota,
  onCreateFull,
  onCreateQuick,
  layout = "stack",
}: FlashcardCreateModeBarProps) {
  const quickDisabled = mode === "quick" && !quickQuota.canCreate;

  return (
    <section
      className={cn(
        "flex w-full min-w-0 flex-col gap-3 rounded-[22px] bg-[color:var(--bloomora-surface-1)] p-4 shadow-bloomora-card ring-1 ring-[color:var(--bloomora-border)]",
        layout === "row" && "max-w-full",
      )}
    >
      <div className="grid w-full grid-cols-[repeat(auto-fit,minmax(min(100%,13rem),1fr))] items-center gap-2.5">
        <button
          type="button"
          onClick={() => (mode === "quick" ? onCreateQuick() : onCreateFull())}
          disabled={quickDisabled}
          title={
            quickDisabled
              ? `Límite de ${quickQuota.limit} tarjetas rápidas hoy`
              : mode === "quick"
                ? "Añadir palabra y significado al momento"
                : "Crear una palabra completa"
          }
          className={cn(
            "inline-flex min-h-11 w-full items-center justify-center gap-2 rounded-full bg-[color:var(--bloomora-accent-bg)] px-5 text-sm font-bold text-[color:var(--bloomora-accent-on)] shadow-sm transition hover:brightness-110",
            quickDisabled &&
              "cursor-not-allowed opacity-50 hover:brightness-100",
          )}
        >
          <span className="text-lg leading-none" aria-hidden>
            +
          </span>
          Nueva palabra
        </button>

        <div
          className="grid min-h-11 w-full grid-cols-2 items-center rounded-full bg-[color:var(--bloomora-surface-2)] p-1 ring-1 ring-[color:var(--bloomora-border)]"
          role="group"
          aria-label="Modo de creación"
        >
          <button
            type="button"
            onClick={() => onModeChange("full")}
            className={cn(
              "inline-flex min-h-9 min-w-0 items-center justify-center rounded-full px-3 text-xs font-semibold transition",
              mode === "full"
                ? "bg-[color:var(--bloomora-surface-1)] text-[color:var(--bloomora-text)] shadow-sm ring-1 ring-[color:var(--bloomora-border)]"
                : "text-[color:var(--bloomora-text-muted)] hover:text-[color:var(--bloomora-text)]",
            )}
          >
            Completo
          </button>
          <button
            type="button"
            onClick={() => onModeChange("quick")}
            className={cn(
              "inline-flex min-h-9 min-w-0 items-center justify-center rounded-full px-3 text-xs font-semibold transition",
              mode === "quick"
                ? "bg-[color:var(--bloomora-surface-1)] text-[color:var(--bloomora-text)] shadow-sm ring-1 ring-[color:var(--bloomora-border)]"
                : "text-[color:var(--bloomora-text-muted)] hover:text-[color:var(--bloomora-text)]",
            )}
          >
            Rápido
          </button>
        </div>
      </div>

      {mode === "quick" ? (
        <p className="text-xs leading-snug text-[color:var(--bloomora-text-muted)]">
          Palabra y significado al instante (hasta {QUICK_FLASHCARD_DAILY_LIMIT} al día).
          {quickQuota.canCreate ? (
            <span className="font-semibold text-[color:var(--bloomora-accent)]">
              {" "}
              · {quickQuota.remaining} restante{quickQuota.remaining === 1 ? "" : "s"} hoy
            </span>
          ) : (
            <span className="font-semibold text-[color:var(--bloomora-accent)]">
              {" "}
              · Límite de hoy alcanzado
            </span>
          )}
        </p>
      ) : null}
    </section>
  );
}
