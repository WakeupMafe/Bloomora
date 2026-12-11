import { cn } from "@/utils/cn";

type FlashcardAnswerButtonsProps = {
  wrong: boolean;
  right: boolean;
  onWrong: () => void;
  onRight: () => void;
};

function CrossIcon() {
  return (
    <svg
      viewBox="0 0 24 24"
      fill="none"
      aria-hidden
      className="size-[21px] shrink-0"
    >
      <path
        d="M6 6l12 12M18 6L6 18"
        stroke="currentColor"
        strokeWidth="2.25"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
    </svg>
  );
}

function TickIcon() {
  return (
    <svg
      viewBox="0 0 24 24"
      fill="none"
      aria-hidden
      className="size-[21px] shrink-0"
    >
      <path
        d="M5 12.5l4.5 4.5L19 7.5"
        stroke="currentColor"
        strokeWidth="2.25"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
    </svg>
  );
}

export function FlashcardAnswerButtons({
  wrong,
  right,
  onWrong,
  onRight,
}: FlashcardAnswerButtonsProps) {
  return (
    <div
      role="group"
      aria-label="¿Cómo te fue con esta carta?"
      className="mt-[21px] flex items-center gap-[34px]"
    >
      <button
        type="button"
        onClick={onWrong}
        aria-pressed={wrong}
        aria-label="Me equivoqué"
        title="Me equivoqué"
        className={cn(
          "flex size-[55px] items-center justify-center rounded-full text-[color:var(--bloomora-danger)] shadow-md transition hover:scale-105 active:scale-95",
          wrong
            ? "bg-[color:var(--bloomora-danger-soft)] ring-2 ring-[color:var(--bloomora-danger)]"
            : "bg-[color:var(--bloomora-surface-1)] ring-1 ring-[color:var(--bloomora-border)] hover:bg-[color:var(--bloomora-danger-soft)]",
        )}
      >
        <CrossIcon />
      </button>
      <button
        type="button"
        onClick={onRight}
        aria-pressed={right}
        aria-label="Lo hice bien"
        title="Lo hice bien"
        className={cn(
          "flex size-[55px] items-center justify-center rounded-full text-[color:var(--bloomora-success)] shadow-md transition hover:scale-105 active:scale-95",
          right
            ? "bg-[color:var(--bloomora-success-soft)] ring-2 ring-[color:var(--bloomora-success)]"
            : "bg-[color:var(--bloomora-surface-1)] ring-1 ring-[color:var(--bloomora-border)] hover:bg-[color:var(--bloomora-success-soft)]",
        )}
      >
        <TickIcon />
      </button>
    </div>
  );
}
