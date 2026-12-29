import { useMemo, useRef, useState } from "react";
import {
  CheckIcon,
  CloseIcon,
  CopyIcon,
  ImportTextIcon,
} from "@/features/flashcards/FlashcardIcons";
import {
  buildFlashcardImportPreview,
  FLASHCARD_IMPORT_EXAMPLE,
  FLASHCARD_IMPORT_TEMPLATE,
  type FlashcardImportIssue,
} from "@/features/flashcards/flashcardTextImport";
import type {
  EnglishFlashcard,
  EnglishFlashcardInput,
} from "@/types/englishFlashcard";
import { cn } from "@/utils/cn";

type FlashcardTextImportModalProps = {
  cards: EnglishFlashcard[];
  isPending: boolean;
  errorMessage: string | null;
  onClose: () => void;
  onImport: (inputs: EnglishFlashcardInput[]) => void;
};

const secondaryButtonClass =
  "inline-flex min-h-9 shrink-0 items-center gap-1.5 rounded-full bg-[color:var(--bloomora-surface-2)] px-3.5 text-xs font-bold text-[color:var(--bloomora-text)] ring-1 ring-[color:var(--bloomora-border)] transition hover:bg-[color:var(--bloomora-surface-3)] disabled:cursor-not-allowed disabled:opacity-45";

const errorTextClass =
  "rounded-[14px] bg-[color:var(--bloomora-danger-soft)] px-3 py-2 text-xs font-semibold text-[color:var(--bloomora-danger-fg)]";

function PreviewCount({
  label,
  value,
  danger = false,
}: {
  label: string;
  value: number;
  danger?: boolean;
}) {
  return (
    <span
      className={cn(
        "rounded-full px-3 py-1 text-xs font-bold ring-1",
        danger
          ? "bg-[color:var(--bloomora-danger-soft)] text-[color:var(--bloomora-danger-fg)] ring-[color:var(--bloomora-danger-fg)]"
          : "bg-[color:var(--bloomora-surface-1)] text-[color:var(--bloomora-text)] ring-[color:var(--bloomora-border)]",
      )}
    >
      {label}: {value}
    </span>
  );
}

function IssueList({
  title,
  issues,
  danger = false,
}: {
  title: string;
  issues: FlashcardImportIssue[];
  danger?: boolean;
}) {
  if (issues.length === 0) return null;
  return (
    <div className="mt-3">
      <p
        className={cn(
          "text-xs font-bold",
          danger
            ? "text-[color:var(--bloomora-danger-fg)]"
            : "text-[color:var(--bloomora-text)]",
        )}
      >
        {title}
      </p>
      <ul className="mt-1 flex max-h-36 list-none flex-col gap-1 overflow-y-auto p-0">
        {issues.map((issue) => (
          <li
            key={issue.position}
            className="break-words text-xs text-[color:var(--bloomora-text-muted)]"
          >
            <span className="font-bold text-[color:var(--bloomora-text)]">
              Tarjeta {issue.position}
              {issue.word ? ` (${issue.word})` : ""}:
            </span>{" "}
            {issue.messages.join(". ")}
          </li>
        ))}
      </ul>
    </div>
  );
}

export function FlashcardTextImportModal({
  cards,
  isPending,
  errorMessage,
  onClose,
  onImport,
}: FlashcardTextImportModalProps) {
  const fileRef = useRef<HTMLInputElement>(null);
  const [text, setText] = useState("");
  const [copyState, setCopyState] = useState<"idle" | "copied" | "failed">(
    "idle",
  );
  const [fileFailed, setFileFailed] = useState(false);

  const preview = useMemo(
    () => buildFlashcardImportPreview(text, cards),
    [text, cards],
  );
  const readyCount = preview.ready.length;

  const close = () => {
    if (!isPending) onClose();
  };

  const copyTemplate = async () => {
    try {
      await navigator.clipboard.writeText(FLASHCARD_IMPORT_TEMPLATE);
      setCopyState("copied");
    } catch {
      setCopyState("failed");
    }
  };

  const loadFile = async (file: File | undefined) => {
    if (!file) return;
    try {
      setText(await file.text());
      setFileFailed(false);
    } catch {
      setFileFailed(true);
    }
  };

  return (
    <div
      className="fixed inset-0 z-[10085] flex items-center justify-center bg-black/40 p-4 backdrop-blur-[2px]"
      role="dialog"
      aria-modal="true"
      aria-labelledby="flashcard-import-modal-title"
      onMouseDown={(e) => {
        if (e.target === e.currentTarget) close();
      }}
    >
      <div className="flex max-h-[90dvh] w-full max-w-2xl flex-col rounded-[24px] bg-[color:var(--bloomora-surface-1)] text-[color:var(--bloomora-text)] shadow-2xl ring-1 ring-[color:var(--bloomora-border)]">
        <div className="flex items-start justify-between gap-3 p-5 pb-0">
          <div>
            <h2
              id="flashcard-import-modal-title"
              className="text-lg font-bold tracking-tight"
              style={{ fontFamily: "Poppins, sans-serif" }}
            >
              Importar desde texto
            </h2>
            <p className="mt-0.5 text-xs text-[color:var(--bloomora-text-muted)]">
              Crea varias tarjetas de una sola vez
            </p>
          </div>
          <button
            type="button"
            onClick={close}
            disabled={isPending}
            aria-label="Cerrar"
            className="grid size-8 shrink-0 place-items-center rounded-full bg-[color:var(--bloomora-surface-2)] text-[color:var(--bloomora-text-muted)] transition hover:bg-[color:var(--bloomora-surface-3)] disabled:cursor-not-allowed disabled:opacity-45"
          >
            <CloseIcon />
          </button>
        </div>

        <div className="flex min-h-0 flex-1 flex-col gap-4 overflow-y-auto p-5">
          <section className="rounded-[18px] bg-[color:var(--bloomora-surface-2)] p-4 ring-1 ring-[color:var(--bloomora-border)]">
            <div className="flex items-start justify-between gap-3">
              <p className="text-xs leading-relaxed text-[color:var(--bloomora-text-muted)]">
                Separa las tarjetas con una línea --- y escribe cada dato en una
                sola línea. WORD y MEANING son obligatorias; lo demás es
                opcional. Copia la plantilla y dásela a una IA para que genere
                tus tarjetas.
              </p>
              <button
                type="button"
                onClick={() => void copyTemplate()}
                className={secondaryButtonClass}
              >
                {copyState === "copied" ? <CheckIcon /> : <CopyIcon />}
                <span aria-live="polite">
                  {copyState === "copied"
                    ? "Plantilla copiada"
                    : "Copiar plantilla"}
                </span>
              </button>
            </div>
            <pre className="mt-3 select-text overflow-x-auto whitespace-pre-wrap break-words font-mono text-[11px] leading-relaxed text-[color:var(--bloomora-text)]">
              {FLASHCARD_IMPORT_EXAMPLE}
            </pre>
            {copyState === "failed" ? (
              <p role="alert" className={cn("mt-3", errorTextClass)}>
                No se pudo copiar. Selecciona el ejemplo y cópialo a mano.
              </p>
            ) : null}
          </section>

          <section>
            <div className="flex items-center justify-between gap-3">
              <label
                htmlFor="flashcard-import-text"
                className="text-sm font-semibold"
              >
                Texto de las tarjetas
              </label>
              <input
                ref={fileRef}
                type="file"
                accept=".txt,text/plain"
                className="hidden"
                onChange={(e) => {
                  const file = e.target.files?.[0];
                  e.target.value = "";
                  void loadFile(file);
                }}
              />
              <button
                type="button"
                onClick={() => fileRef.current?.click()}
                disabled={isPending}
                className={secondaryButtonClass}
              >
                <ImportTextIcon className="size-4" />
                Cargar archivo .txt
              </button>
            </div>
            <textarea
              id="flashcard-import-text"
              value={text}
              onChange={(e) => setText(e.target.value)}
              disabled={isPending}
              rows={10}
              spellCheck={false}
              placeholder="Pega aquí tus tarjetas…"
              className="bloomora-form-input mt-2 block min-h-48 w-full resize-y rounded-[18px] border-0 px-4 py-3 text-sm font-medium text-[color:var(--bloomora-text)] outline-none ring-1 ring-[color:var(--bloomora-border)] placeholder:text-[color:var(--bloomora-text-muted)] focus:ring-2 focus:ring-[color:var(--bloomora-focus)]"
            />
            {fileFailed ? (
              <p role="alert" className={cn("mt-2", errorTextClass)}>
                No se pudo leer el archivo.
              </p>
            ) : null}
          </section>

          {text.trim() ? (
            <section className="rounded-[18px] bg-[color:var(--bloomora-surface-2)] p-4 ring-1 ring-[color:var(--bloomora-border)]">
              <h3 className="text-sm font-bold">Vista previa</h3>
              {preview.total === 0 ? (
                <p className="mt-1 text-xs text-[color:var(--bloomora-text-muted)]">
                  No se encontró ninguna tarjeta. Revisa que el texto siga el
                  formato del ejemplo.
                </p>
              ) : (
                <>
                  <div className="mt-2 flex flex-wrap gap-2">
                    <PreviewCount label="Leídas" value={preview.total} />
                    <PreviewCount label="Listas" value={readyCount} />
                    <PreviewCount
                      label="Con error"
                      value={preview.errors.length}
                      danger={preview.errors.length > 0}
                    />
                    <PreviewCount
                      label="Omitidas"
                      value={preview.skipped.length}
                    />
                  </div>
                  <IssueList
                    title="Con error (no se importan)"
                    issues={preview.errors}
                    danger
                  />
                  <IssueList
                    title="Repetidas (se omiten)"
                    issues={preview.skipped}
                  />
                </>
              )}
            </section>
          ) : null}
        </div>

        <div className="border-t border-[color:var(--bloomora-border)] p-5">
          {errorMessage ? (
            <p role="alert" className={cn("mb-3", errorTextClass)}>
              {errorMessage}
            </p>
          ) : null}
          <div className="flex items-center justify-end gap-2">
            <button
              type="button"
              onClick={close}
              disabled={isPending}
              className="inline-flex min-h-10 items-center justify-center rounded-full px-4 text-sm font-bold text-[color:var(--bloomora-text-muted)] transition hover:text-[color:var(--bloomora-text)] disabled:cursor-not-allowed disabled:opacity-45"
            >
              Cancelar
            </button>
            <button
              type="button"
              onClick={() => onImport(preview.ready)}
              disabled={isPending || readyCount === 0}
              className="inline-flex min-h-10 items-center justify-center rounded-full bg-[color:var(--bloomora-accent-bg)] px-5 text-sm font-bold text-[color:var(--bloomora-accent-on)] shadow-sm transition hover:brightness-110 disabled:cursor-not-allowed disabled:opacity-45"
            >
              {isPending
                ? "Importando…"
                : `Importar ${readyCount} ${readyCount === 1 ? "tarjeta" : "tarjetas"}`}
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}
