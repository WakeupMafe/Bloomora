import { useEffect, useMemo, useState } from "react";
import { useSearchParams } from "react-router-dom";
import { useBloomoraToast } from "@/contexts/BloomoraToastContext";
import { useUserPhone } from "@/contexts/UserPhoneContext";
import { EnglishFlashcardForm } from "@/features/flashcards/EnglishFlashcardForm";
import { EnglishFlashcardList } from "@/features/flashcards/EnglishFlashcardList";
import { EnglishFlashcardQuickForm } from "@/features/flashcards/EnglishFlashcardQuickForm";
import {
  DownloadIcon,
  ImportTextIcon,
} from "@/features/flashcards/FlashcardIcons";
import { FlashcardTextImportModal } from "@/features/flashcards/FlashcardTextImportModal";
import { useFlashcardErrorMarks } from "@/features/flashcards/flashcardErrorMarks";
import { exportFlashcardsPdf } from "@/features/flashcards/flashcardPdfExport";
import {
  evaluateQuickFlashcardQuota,
  quickQuotaMessage,
  type FlashcardCreateMode,
} from "@/features/flashcards/flashcardQuickMode";
import { useBloomoraAlert } from "@/contexts/BloomoraAlertContext";
import { useProPaywall } from "@/features/pro/ProPaywallContext";
import {
  useBloomoraEnglishFlashcards,
  useEnglishFlashcardMutations,
} from "@/hooks/useBloomoraEnglishFlashcards";
import { useBloomoraPro } from "@/hooks/useBloomoraPro";
import { useMediaQuery } from "@/hooks/useMediaQuery";
import { isBloomoraNativeApp } from "@/lib/nativePlatform";
import { messageFromSupabaseError } from "@/lib/supabaseError";
import type {
  EnglishFlashcard,
  EnglishFlashcardInput,
} from "@/types/englishFlashcard";

type ViewMode = "list" | "form";

function wordCountLabel(n: number): string {
  if (n === 1) return "1 palabra";
  return `${n} palabras`;
}

export function EnglishFlashcardsPage() {
  const { cedula } = useUserPhone();
  const { isPro, isLoading: proLoading } = useBloomoraPro();
  const { openPaywall } = useProPaywall();
  const { showToast } = useBloomoraToast();
  const { alert: showAlert } = useBloomoraAlert();
  const [searchParams, setSearchParams] = useSearchParams();
  const { data: cards = [], isLoading } = useBloomoraEnglishFlashcards(cedula);
  const { insertMut, insertBatchMut, updateMut, deleteMut } =
    useEnglishFlashcardMutations(cedula);
  const { ofCards } = useFlashcardErrorMarks();
  const isDesktop = useMediaQuery("(min-width: 1024px)");
  const canImportText = isDesktop && !isBloomoraNativeApp();

  const [view, setView] = useState<ViewMode>("list");
  const [createMode, setCreateMode] = useState<FlashcardCreateMode>("full");
  const [createModalOpen, setCreateModalOpen] = useState(false);
  const [reviewModalOpen, setReviewModalOpen] = useState(false);
  const [importModalOpen, setImportModalOpen] = useState(false);
  const [editing, setEditing] = useState<EnglishFlashcard | null>(null);
  const [search, setSearch] = useState("");
  const [categoryFilter, setCategoryFilter] = useState("");
  const [deleteTarget, setDeleteTarget] = useState<EnglishFlashcard | null>(
    null,
  );
  const [autoReviewCategory, setAutoReviewCategory] = useState<string | null>(
    null,
  );

  const quickQuota = useMemo(() => evaluateQuickFlashcardQuota(cards), [cards]);
  const errorCount = ofCards(cards).length;

  useEffect(() => {
    if (isLoading || searchParams.get("crear") !== "rapido") return;
    setSearchParams({}, { replace: true });
    void (async () => {
      const quota = evaluateQuickFlashcardQuota(cards);
      if (!quota.canCreate) {
        await showAlert({
          title: "Modo rápido no disponible",
          description: quickQuotaMessage(quota),
        });
        return;
      }
      setCreateMode("quick");
      setEditing(null);
      setView("form");
    })();
  }, [cards, isLoading, searchParams, setSearchParams, showAlert]);

  useEffect(() => {
    if (isLoading) return;
    const repasar = searchParams.get("repasar");
    if (!repasar) return;
    setSearchParams({}, { replace: true });
    setCategoryFilter(repasar);
    setAutoReviewCategory(repasar);
  }, [isLoading, searchParams, setSearchParams]);

  const tryOpenCreate = async (mode: FlashcardCreateMode) => {
    if (mode === "quick") {
      const quota = evaluateQuickFlashcardQuota(cards);
      if (!quota.canCreate) {
        await showAlert({
          title: "Modo rápido no disponible",
          description: quickQuotaMessage(quota),
        });
        return;
      }
    }
    setCreateMode(mode);
    setEditing(null);
    setView("form");
  };

  const openEdit = (card: EnglishFlashcard) => {
    setEditing(card);
    setCreateMode("full");
    setView("form");
  };

  const closeForm = () => {
    setEditing(null);
    setView("list");
  };

  const handleSave = (input: EnglishFlashcardInput) => {
    if (!cedula) return;
    if (editing) {
      updateMut.mutate(
        { id: editing.id, input },
        {
          onSuccess: () => {
            const completed = editing.isQuickDraft && !input.isQuickDraft;
            showToast(
              completed ? "Tarjeta rápida completada" : "Flashcard actualizada",
            );
            closeForm();
          },
          onError: (err) =>
            showToast(messageFromSupabaseError(err), { duration: 8000 }),
        },
      );
    } else {
      insertMut.mutate(input, {
        onSuccess: () => {
          showToast(
            input.entryMode === "quick"
              ? "Palabra guardada en modo rápido"
              : "¡Palabra guardada!",
          );
          closeForm();
        },
        onError: (err) =>
          showToast(messageFromSupabaseError(err), { duration: 8000 }),
      });
    }
  };

  const isFormPending = insertMut.isPending || updateMut.isPending;

  const handleImport = (inputs: EnglishFlashcardInput[]) => {
    insertBatchMut.mutate(inputs, {
      onSuccess: (count) => {
        setImportModalOpen(false);
        showToast(
          count === 1
            ? "Se importó 1 tarjeta"
            : `Se importaron ${count} tarjetas`,
        );
      },
    });
  };

  const handleExportPdf = async () => {
    if (!cards.length) {
      await showAlert({
        title: "Sin flashcards",
        description:
          "Añade al menos una palabra para generar el listado en PDF.",
      });
      return;
    }
    const ok = await exportFlashcardsPdf(cards, () => {
      showToast("En la ventana de impresión elige Guardar como PDF.");
    });
    if (!ok) {
      showToast(
        "No se pudo abrir la ventana de impresión. Revisa el bloqueador de ventanas emergentes.",
      );
    }
  };

  const listSubtitle = isLoading
    ? "Cargando…"
    : errorCount > 0
      ? `${wordCountLabel(cards.length)} · ${errorCount} para repasar`
      : wordCountLabel(cards.length);

  const formTitle = editing
    ? editing.isQuickDraft
      ? "Completar tarjeta rápida"
      : "Editar palabra"
    : createMode === "quick"
      ? "Nueva tarjeta rápida"
      : "Nueva palabra";

  const formSubtitle = editing?.isQuickDraft
    ? "Añade ejemplos para finalizar. La imagen es opcional."
    : createMode === "quick"
      ? "Solo palabra y significado por ahora."
      : "Completa palabra y significado. La imagen es opcional.";

  if (!proLoading && !isPro) {
    return (
      <div className="mx-auto max-w-lg px-4 py-12 text-center">
        <div className="rounded-[1.75rem] border border-bloomora-line bg-bloomora-white p-6 shadow-sm">
          <span className="inline-flex items-center gap-1.5 rounded-full bg-bloomora-lavender-50 px-3 py-1 text-xs font-bold text-bloomora-violet">
            Bloomora Pro
          </span>
          <h1 className="mt-3 text-xl font-bold text-bloomora-deep">
            Flashcards de Inglés
          </h1>
          <p className="mt-2 text-sm text-bloomora-text-muted">
            Repasa vocabulario con tarjetas interactivas, pronunciación y exportación a PDF.
          </p>
          <button
            type="button"
            onClick={() => openPaywall("flashcards")}
            className="mt-5 inline-flex h-12 w-full items-center justify-center rounded-full bg-[linear-gradient(135deg,var(--bloomora-btn-from),var(--bloomora-btn-to))] px-5 text-sm font-bold text-[color:var(--bloomora-on-accent)] shadow-md"
          >
            Desbloquear con Bloomora Pro
          </button>
        </div>
      </div>
    );
  }

  return (
    <div
      className="flashcards-page min-h-dvh w-full max-w-none overflow-x-clip bg-bloomora-snow text-[color:var(--bloomora-text)]"
      style={{ fontFamily: "Quicksand, Poppins, sans-serif" }}
    >
      <div className="mx-auto w-[max(88%,min(92%,60rem))] max-w-full pb-16 pt-5">
      <header className="flex flex-wrap items-center justify-between gap-3">
        <div className="min-w-[14rem] flex-1">
          <h1
            className="text-[clamp(1.35rem,1.1rem+1.1vw,1.85rem)] font-bold leading-tight tracking-tight text-[color:var(--bloomora-text)]"
            style={{ fontFamily: "Poppins, sans-serif" }}
          >
            {view === "list" ? "English Flashcards" : formTitle}
          </h1>
          <p className="mt-0.5 text-xs font-medium leading-snug text-[color:var(--bloomora-text-muted)] sm:text-sm">
            {view === "list" ? listSubtitle : formSubtitle}
          </p>
        </div>

        {view === "list" ? (
          <div className="flex flex-wrap items-center gap-2">
            <button
              type="button"
              onClick={() => setCreateModalOpen(true)}
              className="inline-flex min-h-10 shrink-0 items-center justify-center rounded-full bg-[color:var(--bloomora-accent-bg)] px-4 text-xs font-bold text-[color:var(--bloomora-accent-on)] shadow-sm transition hover:brightness-110 sm:text-sm"
            >
              + Nueva palabra
            </button>
            <button
              type="button"
              onClick={() => setReviewModalOpen(true)}
              disabled={isLoading || cards.length === 0}
              className="inline-flex min-h-10 shrink-0 items-center gap-1.5 rounded-full bg-[color:var(--bloomora-surface-1)] px-4 text-xs font-bold text-[color:var(--bloomora-text)] ring-1 ring-[color:var(--bloomora-border)] transition hover:bg-[color:var(--bloomora-surface-2)] disabled:cursor-not-allowed disabled:opacity-45 sm:text-sm"
            >
              Repasar
              {errorCount > 0 ? (
                <span className="grid h-5 min-w-5 place-items-center rounded-full bg-[color:var(--bloomora-accent-bg)] px-1.5 text-[11px] font-extrabold text-[color:var(--bloomora-accent-on)]">
                  {errorCount}
                </span>
              ) : null}
            </button>
            <button
              type="button"
              onClick={() => void handleExportPdf()}
              disabled={isLoading || cards.length === 0}
              aria-label="Descargar PDF"
              title="Descargar PDF"
              className="inline-flex min-h-10 shrink-0 items-center gap-1.5 rounded-full bg-[color:var(--bloomora-surface-1)] px-3.5 text-xs font-semibold text-[color:var(--bloomora-text)] ring-1 ring-[color:var(--bloomora-border)] transition hover:bg-[color:var(--bloomora-surface-2)] disabled:cursor-not-allowed disabled:opacity-45"
            >
              <DownloadIcon className="size-4" />
              PDF
            </button>
            {canImportText ? (
              <button
                type="button"
                onClick={() => {
                  insertBatchMut.reset();
                  setImportModalOpen(true);
                }}
                disabled={isLoading}
                className="inline-flex min-h-10 shrink-0 items-center gap-1.5 rounded-full bg-[color:var(--bloomora-surface-1)] px-3.5 text-xs font-semibold text-[color:var(--bloomora-text)] ring-1 ring-[color:var(--bloomora-border)] transition hover:bg-[color:var(--bloomora-surface-2)] disabled:cursor-not-allowed disabled:opacity-45"
              >
                <ImportTextIcon className="size-4" />
                Importar desde texto
              </button>
            ) : null}
          </div>
        ) : null}
      </header>

      {view === "form" && cedula ? (
        <div className="mt-6">
          {!editing && createMode === "quick" ? (
            <EnglishFlashcardQuickForm
              isPending={isFormPending}
              remainingToday={quickQuota.canCreate ? quickQuota.remaining : 0}
              onCancel={closeForm}
              onSave={handleSave}
            />
          ) : (
            <EnglishFlashcardForm
              cedula={cedula}
              editing={editing}
              isPending={isFormPending}
              onCancel={closeForm}
              onSave={handleSave}
            />
          )}
        </div>
      ) : null}

      {view === "list" ? (
        <div className="mt-4 flex flex-col gap-4">
          {isLoading ? (
            <p className="text-sm text-[color:var(--bloomora-text-muted)]">Cargando flashcards…</p>
          ) : (
            <EnglishFlashcardList
              cards={cards}
              search={search}
              categoryFilter={categoryFilter}
              autoReviewCategory={autoReviewCategory}
              onAutoReviewHandled={() => setAutoReviewCategory(null)}
              reviewModalOpen={reviewModalOpen}
              onCloseReviewModal={() => setReviewModalOpen(false)}
              onSearchChange={setSearch}
              onCategoryFilterChange={setCategoryFilter}
              onEdit={openEdit}
              deleteTarget={deleteTarget}
              deletePending={deleteMut.isPending}
              onRequestDelete={setDeleteTarget}
              onCancelDelete={() => setDeleteTarget(null)}
              onConfirmDelete={() => {
                if (!deleteTarget) return;
                deleteMut.mutate(deleteTarget.id, {
                  onSuccess: () => {
                    showToast("Flashcard eliminada");
                    setDeleteTarget(null);
                  },
                  onError: () => showToast("No se pudo eliminar."),
                });
              }}
            />
          )}
        </div>
      ) : null}
      </div>
      {canImportText && importModalOpen ? (
        <FlashcardTextImportModal
          cards={cards}
          isPending={insertBatchMut.isPending}
          errorMessage={
            insertBatchMut.error
              ? messageFromSupabaseError(insertBatchMut.error)
              : null
          }
          onClose={() => setImportModalOpen(false)}
          onImport={handleImport}
        />
      ) : null}
      {createModalOpen ? (
        <div
          className="fixed inset-0 z-[10085] flex items-end justify-center bg-black/40 p-0 backdrop-blur-[2px] sm:items-center sm:p-4"
          role="dialog"
          aria-modal="true"
          aria-labelledby="flashcard-create-modal-title"
          onMouseDown={(e) => {
            if (e.target === e.currentTarget) setCreateModalOpen(false);
          }}
        >
          <div className="w-full max-w-md rounded-t-[24px] bg-[color:var(--bloomora-surface-1)] p-5 text-[color:var(--bloomora-text)] shadow-2xl ring-1 ring-[color:var(--bloomora-border)] sm:rounded-[24px]">
            <div className="flex items-start justify-between gap-3">
              <div>
                <h2
                  id="flashcard-create-modal-title"
                  className="text-lg font-bold tracking-tight"
                  style={{ fontFamily: "Poppins, sans-serif" }}
                >
                  Nueva palabra
                </h2>
                <p className="mt-0.5 text-xs text-[color:var(--bloomora-text-muted)]">
                  Elige cómo quieres guardarla hoy
                </p>
              </div>
              <button
                type="button"
                onClick={() => setCreateModalOpen(false)}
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
                  setCreateModalOpen(false);
                  void tryOpenCreate("quick");
                }}
                className="flex w-full items-center justify-between gap-3 rounded-[18px] bg-[color:var(--bloomora-accent-bg)] p-4 text-left text-[color:var(--bloomora-accent-on)] shadow-sm transition hover:brightness-110"
              >
                <div className="min-w-0">
                  <p className="text-sm font-bold">Modo rápido</p>
                  <p className="mt-0.5 text-xs opacity-80">
                    Solo palabra y significado en segundos
                  </p>
                </div>
                <span className="shrink-0 rounded-full bg-white/15 px-2.5 py-1 text-[11px] font-bold">
                  {quickQuota.canCreate
                    ? `${quickQuota.remaining}/${quickQuota.limit} hoy →`
                    : "Límite hoy"}
                </span>
              </button>

              <button
                type="button"
                onClick={() => {
                  setCreateModalOpen(false);
                  void tryOpenCreate("full");
                }}
                className="flex w-full items-center justify-between gap-3 rounded-[18px] bg-[color:var(--bloomora-surface-2)] p-4 text-left text-[color:var(--bloomora-text)] ring-1 ring-[color:var(--bloomora-border)] transition hover:bg-[color:var(--bloomora-surface-3)]"
              >
                <div className="min-w-0">
                  <p className="text-sm font-bold">Modo completo</p>
                  <p className="mt-0.5 text-xs text-[color:var(--bloomora-text-muted)]">
                    Categoría, ejemplos, pronunciación e imagen
                  </p>
                </div>
                <span className="shrink-0 rounded-full bg-[color:var(--bloomora-surface-1)] px-2.5 py-1 text-[11px] font-bold text-[color:var(--bloomora-text-muted)] ring-1 ring-[color:var(--bloomora-border)]">
                  Abrir →
                </span>
              </button>
            </div>
          </div>
        </div>
      ) : null}
    </div>
  );
}
