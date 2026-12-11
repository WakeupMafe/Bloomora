import { useState } from "react";
import { AgendaTaskActionsMenu, ClockIcon } from "@/features/dashboard/AgendaTaskActionsMenu";
import { cn } from "@/utils/cn";

type AgendaTaskRowProps = {
  title: string;
  startLabel: string;
  endLabel: string;
  completed: boolean;
  onToggle: () => void;
  onEdit?: () => void;
  onDelete?: () => void;
  /** Abre el modal de cuenta atrás del bloque (duración = fin − inicio). */
  onOpenBlockCountdown?: () => void;
  /** Subtareas completadas / total (chip n/total junto al título). */
  subtasksDone?: number;
  subtasksTotal?: number;
};

export function AgendaTaskRow({
  title,
  startLabel,
  endLabel,
  completed,
  onToggle,
  onEdit,
  onDelete,
  onOpenBlockCountdown,
  subtasksDone,
  subtasksTotal,
}: AgendaTaskRowProps) {
  const [menuOpen, setMenuOpen] = useState(false);
  const hasActions = Boolean(onOpenBlockCountdown || onEdit || onDelete);

  return (
    <div
      className={cn(
        "group flex flex-col gap-3 px-3 py-4 transition-colors",
        "md:flex-row md:items-center md:gap-4 md:px-2 md:py-3.5",
        "lg:rounded-xl lg:hover:bg-[color:var(--bloomora-surface-3)]",
      )}
    >
      {/* Fila 1 (móvil): ✔ + título con prioridad de ancho · Desktop: misma fila con el bloque de hora a la derecha */}
      <div className="flex min-w-0 flex-1 items-start gap-3 md:items-center">
        <button
          type="button"
          role="checkbox"
          aria-checked={completed}
          onClick={onToggle}
          className={cn(
            "mt-0.5 flex h-7 w-7 shrink-0 items-center justify-center rounded-full border-2 transition-colors md:mt-0 md:h-8 md:w-8",
            completed
              ? "border-bloomora-rose-deep bg-bloomora-rose text-bloomora-white"
              : "border-bloomora-rose/55 bg-bloomora-white/90 hover:border-bloomora-rose group-hover:border-bloomora-rose/80",
          )}
        >
          {completed ? (
            <svg
              className="h-3.5 w-3.5"
              fill="none"
              viewBox="0 0 24 24"
              stroke="currentColor"
              strokeWidth={3}
              aria-hidden
            >
              <path
                strokeLinecap="round"
                strokeLinejoin="round"
                d="M5 13l4 4L19 7"
              />
            </svg>
          ) : null}
        </button>
        <div className="min-w-0 flex-1">
          <p
            className={cn(
              "min-w-0 w-full flex-1 whitespace-normal break-words",
              "font-semibold leading-snug text-bloomora-deep",
              "text-[clamp(0.875rem,0.82rem+0.45vw,0.9375rem)]",
              completed &&
                "text-bloomora-text-muted line-through decoration-bloomora-lilac/45",
            )}
          >
            {title}
            {subtasksTotal ? (
              <span
                className="ml-[8px] inline-flex items-center rounded-full bg-[color:var(--bloomora-surface-3)] px-[8px] py-px align-middle text-[0.6875rem] font-bold tabular-nums text-[color:var(--bloomora-accent)]"
                aria-label={`${subtasksDone ?? 0} de ${subtasksTotal} subtareas`}
              >
                {subtasksDone ?? 0}/{subtasksTotal}
              </span>
            ) : null}
          </p>
          <p
            className={cn(
              "mt-1 whitespace-nowrap",
              "min-w-0 text-left text-[clamp(0.6875rem,0.62rem+0.35vw,0.75rem)] font-semibold tabular-nums tracking-tight text-bloomora-violet/90",
              "md:hidden",
            )}
          >
            {startLabel}
            <span className="mx-0.5 font-normal text-bloomora-text-muted/80">
              –
            </span>
            {endLabel}
          </p>
        </div>
        {hasActions ? (
          <div className="-mr-1 -mt-1 shrink-0 md:hidden">
            <AgendaTaskActionsMenu
              taskTitle={title}
              open={menuOpen}
              onClose={() => setMenuOpen(false)}
              onTriggerClick={() => setMenuOpen((open) => !open)}
              onEdit={onEdit}
              onDelete={onDelete}
              onOpenBlockCountdown={onOpenBlockCountdown}
            />
          </div>
        ) : null}
      </div>

      {/* Fila 2 (móvil): hora + acciones · Desktop: alineado a la derecha en la misma fila */}
      <div
        className={cn(
          "hidden min-w-0 items-center justify-between gap-3 md:flex",
          "pl-10 md:shrink-0 md:justify-end md:gap-3 md:pl-0",
        )}
      >
        <p
          className={cn(
            "min-w-0 text-left text-[clamp(0.6875rem,0.62rem+0.35vw,0.75rem)] font-semibold tabular-nums tracking-tight text-bloomora-violet/90",
            "md:text-right md:text-xs",
          )}
        >
          {startLabel}
          <span className="mx-0.5 font-normal text-bloomora-text-muted/80">
            –
          </span>
          {endLabel}
        </p>
        {onOpenBlockCountdown || onEdit || onDelete ? (
          <div
            className={cn(
              "flex shrink-0 flex-wrap items-center justify-end gap-1.5",
              "opacity-90 md:opacity-0 md:group-hover:opacity-100",
            )}
          >
            {onOpenBlockCountdown ? (
              <button
                type="button"
                aria-label={`Contador regresivo del bloque: ${title}`}
                onClick={onOpenBlockCountdown}
                className="rounded-lg p-1.5 text-bloomora-violet ring-1 ring-[color:var(--bloomora-border)] transition hover:bg-[color:var(--bloomora-surface-3)] md:p-1"
              >
                <ClockIcon className="size-[1.125rem] md:size-4" />
              </button>
            ) : null}
            {onEdit ? (
              <button
                type="button"
                aria-label="Editar tarea"
                onClick={onEdit}
                className="rounded-lg px-2 py-1.5 text-[clamp(0.6875rem,0.62rem+0.35vw,0.75rem)] font-semibold text-bloomora-violet ring-1 ring-[color:var(--bloomora-border)] hover:bg-[color:var(--bloomora-surface-2)] md:py-1 md:text-[11px]"
              >
                Editar
              </button>
            ) : null}
            {onDelete ? (
              <button
                type="button"
                aria-label="Eliminar tarea"
                onClick={onDelete}
                className="rounded-lg px-2 py-1.5 text-[clamp(0.6875rem,0.62rem+0.35vw,0.75rem)] font-semibold text-red-600/90 ring-1 ring-red-200/60 hover:bg-red-50/80 md:py-1 md:text-[11px]"
              >
                ✕
              </button>
            ) : null}
          </div>
        ) : null}
      </div>
    </div>
  );
}
