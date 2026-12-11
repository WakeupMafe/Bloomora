import { type FormEvent, type KeyboardEvent, useMemo, useState } from 'react'
import type { AgendaSubtask } from '@/data/dashboardMock'
import { Button } from '@/components/ui/Button'
import { cn } from '@/utils/cn'

export type AgendaTaskSubstepsProps = {
  taskId: string
  subtasks: AgendaSubtask[]
  isAdding?: boolean
  isTogglingSubtaskId?: string | null
  isRemovingSubtaskId?: string | null
  isRenamingSubtaskId?: string | null
  onAdd: (title: string) => void
  onToggle: (subtaskId: string, completed: boolean) => void
  onRemove: (subtaskId: string) => void
  /** Debe resolverse cuando el guardado termina (p. ej. `mutateAsync`) para cerrar el editor. */
  onRename: (subtaskId: string, title: string) => void | Promise<void>
}

const TREE_LINE =
  'pointer-events-none absolute rounded-full bg-[color:var(--bloomora-border-strong)] opacity-50'

function IconList() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={2} strokeLinecap="round" strokeLinejoin="round" className="size-4" aria-hidden>
      <path d="M9 6h11M9 12h11M9 18h11" />
      <path d="M4 6l1 1 2-2M4 12l1 1 2-2M4 18l1 1 2-2" />
    </svg>
  )
}

function IconCaret({ open }: { open: boolean }) {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={2} strokeLinecap="round" strokeLinejoin="round" className={cn('size-[18px] transition-transform duration-200', open && 'rotate-180')} aria-hidden>
      <path d="M6 9l6 6 6-6" />
    </svg>
  )
}

function IconCheck() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={3} strokeLinecap="round" strokeLinejoin="round" className="size-3" aria-hidden>
      <path d="M5 12.5l4.5 4.5L19 7.5" />
    </svg>
  )
}

function IconPencil() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={1.8} strokeLinecap="round" strokeLinejoin="round" className="size-4" aria-hidden>
      <path d="M4 20l4-1 11-11-3-3L5 16z" />
    </svg>
  )
}

function IconX() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={1.8} strokeLinecap="round" strokeLinejoin="round" className="size-4" aria-hidden>
      <path d="M6 6l12 12M18 6L6 18" />
    </svg>
  )
}

function IconPlus() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={2.6} strokeLinecap="round" className="size-[13px]" aria-hidden>
      <path d="M12 5v14M5 12h14" />
    </svg>
  )
}

export function AgendaTaskSubsteps({
  taskId,
  subtasks,
  isAdding,
  isTogglingSubtaskId,
  isRemovingSubtaskId,
  isRenamingSubtaskId,
  onAdd,
  onToggle,
  onRemove,
  onRename,
}: AgendaTaskSubstepsProps) {
  const [open, setOpen] = useState(false)
  const [adding, setAdding] = useState(false)
  const [draft, setDraft] = useState('')
  const [editingId, setEditingId] = useState<string | null>(null)
  const [editDraft, setEditDraft] = useState('')
  const safeSubtasks = useMemo(
    () => (Array.isArray(subtasks) ? subtasks : []),
    [subtasks],
  )
  const activeEditingId = safeSubtasks.some((s) => s.id === editingId)
    ? editingId
    : null

  const summary = useMemo(() => {
    const done = safeSubtasks.filter((s) => s.completed).length
    const total = safeSubtasks.length
    if (total === 0) return null
    const tone =
      done === 0 ? 'pending' : done >= total ? 'done' : 'progress'
    return {
      label: `${done}/${total}`,
      tone,
      percent: Math.round((done / total) * 100),
    } as const
  }, [safeSubtasks])

  const closeAdd = () => {
    setAdding(false)
    setDraft('')
  }

  const handleAdd = (e: FormEvent) => {
    e.preventDefault()
    const t = draft.trim()
    if (!t || isAdding) return
    onAdd(t)
    setDraft('')
  }

  const handleAddKeyDown = (e: KeyboardEvent<HTMLInputElement>) => {
    if (e.key !== 'Escape') return
    e.preventDefault()
    closeAdd()
  }

  const startEdit = (s: AgendaSubtask) => {
    setEditingId(s.id)
    setEditDraft(s.title)
  }

  const cancelEdit = () => {
    setEditingId(null)
    setEditDraft('')
  }

  const handleSaveEdit = async (e: FormEvent) => {
    e.preventDefault()
    if (!editingId) return
    const t = editDraft.trim()
    if (!t) return
    try {
      await Promise.resolve(onRename(editingId, t))
      setEditingId(null)
      setEditDraft('')
    } catch {
      /* el padre muestra toast; editor sigue abierto */
    }
  }

  const busyFor = (id: string) =>
    isTogglingSubtaskId === id ||
    isRemovingSubtaskId === id ||
    isRenamingSubtaskId === id

  return (
    <div className="mx-3 mb-3 overflow-hidden rounded-[21px] border border-[color:var(--bloomora-border)] bg-bloomora-blush md:mx-2">
      <button
        type="button"
        id={`agenda-substeps-toggle-${taskId}`}
        onClick={() => setOpen((o) => !o)}
        className="flex min-h-[55px] w-full items-center gap-[13px] px-[13px] py-[8px] text-left transition-colors hover:bg-[color:color-mix(in_srgb,var(--bloomora-accent)_8%,transparent)] md:px-[21px]"
        aria-expanded={open}
        aria-controls={`agenda-substeps-panel-${taskId}`}
      >
        <span
          className="grid size-[34px] shrink-0 place-items-center rounded-[13px] border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] text-[color:var(--bloomora-accent)] shadow-sm"
          aria-hidden
        >
          <IconList />
        </span>
        <span className="shrink-0 text-[0.9375rem] font-bold tracking-tight text-bloomora-deep">
          Subtareas
        </span>
        {summary ? (
          <span
            className={cn(
              'bloomora-substeps-ratio shrink-0 text-[0.8125rem] font-bold tabular-nums',
              summary.tone === 'pending' && 'bloomora-substeps-ratio--pending',
              summary.tone === 'progress' && 'bloomora-substeps-ratio--progress',
              summary.tone === 'done' && 'bloomora-substeps-ratio--done',
            )}
          >
            {summary.label}
          </span>
        ) : null}
        {summary ? (
          <span
            className="h-2 min-w-[21px] flex-1 overflow-hidden rounded-full border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)]"
            aria-hidden
          >
            <span
              className="block h-full rounded-full bg-[linear-gradient(90deg,var(--bloomora-progress-from),var(--bloomora-progress-to))] transition-[width] duration-300"
              style={{ width: `${summary.percent}%` }}
            />
          </span>
        ) : (
          <span className="flex-1" aria-hidden />
        )}
        <span className="shrink-0 text-[color:var(--bloomora-text-muted)]" aria-hidden>
          <IconCaret open={open} />
        </span>
      </button>

      {open ? (
        <div
          id={`agenda-substeps-panel-${taskId}`}
          role="region"
          aria-labelledby={`agenda-substeps-toggle-${taskId}`}
          className="relative border-t border-[color:var(--bloomora-border)] pb-[21px] pl-[34px] pr-[13px] pt-[13px] md:pr-[21px]"
        >
          <span aria-hidden className={cn(TREE_LINE, 'bottom-[48px] left-[33px] top-0 w-0.5')} />
          {safeSubtasks.length > 0 ? (
            <ol className="mb-[8px] flex flex-col gap-[8px]">
              {safeSubtasks.map((s) => (
                <li key={s.id} className="relative ml-[21px]">
                  <span aria-hidden className={cn(TREE_LINE, '-left-[21px] top-[27px] h-0.5 w-[13px]')} />
                  {activeEditingId === s.id ? (
                    <form
                      className="flex flex-col gap-[8px] rounded-[13px] border border-[color:var(--bloomora-accent)] bg-[color:var(--bloomora-surface-1)] p-[8px]"
                      onSubmit={handleSaveEdit}
                    >
                      <input
                        value={editDraft}
                        onChange={(e) => setEditDraft(e.target.value)}
                        onKeyDown={(e) => {
                          if (e.key !== 'Escape') return
                          e.preventDefault()
                          cancelEdit()
                        }}
                        maxLength={200}
                        className="min-h-[34px] w-full rounded-[8px] border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] px-[13px] py-[8px] text-sm font-semibold text-[color:var(--bloomora-text)] placeholder:text-[color:var(--bloomora-text-muted)] outline-none focus:border-[color:var(--bloomora-accent)]"
                        autoFocus
                        aria-label="Editar subtarea"
                      />
                      <div className="flex flex-wrap gap-[8px]">
                        <Button
                          type="submit"
                          size="sm"
                          disabled={!editDraft.trim() || busyFor(s.id)}
                        >
                          {isRenamingSubtaskId === s.id ? '…' : 'Guardar'}
                        </Button>
                        <Button
                          type="button"
                          variant="ghost"
                          size="sm"
                          disabled={isRenamingSubtaskId === s.id}
                          onClick={cancelEdit}
                        >
                          Cancelar
                        </Button>
                      </div>
                    </form>
                  ) : (
                    <div
                      className={cn(
                        'flex min-h-[55px] items-center gap-[13px] rounded-[13px] border py-[8px] pl-[13px] pr-[8px] transition-colors',
                        s.completed
                          ? 'border-dashed border-[color:var(--bloomora-border-strong)] bg-transparent'
                          : 'border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] shadow-sm',
                      )}
                    >
                      <button
                        type="button"
                        role="checkbox"
                        aria-checked={s.completed}
                        aria-label={
                          s.completed
                            ? `Marcar como pendiente: ${s.title}`
                            : `Completar subtarea: ${s.title}`
                        }
                        disabled={busyFor(s.id)}
                        onClick={() => onToggle(s.id, !s.completed)}
                        className={cn(
                          'flex size-[21px] shrink-0 items-center justify-center rounded-[7px] border-2 transition-colors disabled:opacity-60',
                          s.completed
                            ? 'border-[color:var(--bloomora-accent-bg)] bg-[color:var(--bloomora-accent-bg)] text-[color:var(--bloomora-accent-on)]'
                            : 'border-[color:var(--bloomora-border-strong)] bg-[color:var(--bloomora-surface-1)] hover:border-[color:var(--bloomora-accent)]',
                        )}
                      >
                        {s.completed ? <IconCheck /> : null}
                      </button>
                      <p
                        className={cn(
                          'min-w-0 flex-1 break-words text-[0.875rem] font-semibold leading-snug',
                          s.completed
                            ? 'text-[color:var(--bloomora-text-muted)] line-through decoration-[color:var(--bloomora-border-strong)] decoration-[1.5px]'
                            : 'text-[color:var(--bloomora-text)]',
                        )}
                      >
                        {s.title}
                      </p>
                      <div className="flex shrink-0 items-center">
                        <button
                          type="button"
                          onClick={() => startEdit(s)}
                          disabled={busyFor(s.id)}
                          aria-label={`Editar subtarea: ${s.title}`}
                          className="grid size-[34px] place-items-center rounded-full text-[color:var(--bloomora-text-muted)] transition-colors hover:bg-[color:var(--bloomora-surface-3)] hover:text-[color:var(--bloomora-accent)] disabled:opacity-50"
                        >
                          <IconPencil />
                        </button>
                        <button
                          type="button"
                          onClick={() => onRemove(s.id)}
                          disabled={busyFor(s.id)}
                          aria-label={`Quitar subtarea: ${s.title}`}
                          className="grid size-[34px] place-items-center rounded-full text-[color:var(--bloomora-text-muted)] transition-colors hover:bg-[color:var(--bloomora-danger-soft)] hover:text-[color:var(--bloomora-danger)] disabled:opacity-50"
                        >
                          <IconX />
                        </button>
                      </div>
                    </div>
                  )}
                </li>
              ))}
            </ol>
          ) : null}

          <div className="relative ml-[21px]">
            <span aria-hidden className={cn(TREE_LINE, '-left-[21px] top-[27px] h-0.5 w-[13px]')} />
            {adding ? (
              <form
                onSubmit={handleAdd}
                className="flex min-h-[55px] items-center gap-[8px] rounded-[13px] border border-[color:var(--bloomora-accent)] bg-[color:var(--bloomora-surface-1)] py-[8px] pl-[13px] pr-[8px] shadow-[var(--bloomora-focus-ring)]"
              >
                <span
                  className="size-[21px] shrink-0 rounded-[7px] border-2 border-[color:var(--bloomora-border-strong)]"
                  aria-hidden
                />
                <label className="min-w-0 flex-1">
                  <span className="sr-only">Escribe una subtarea</span>
                  <input
                    value={draft}
                    onChange={(e) => setDraft(e.target.value)}
                    onKeyDown={handleAddKeyDown}
                    onBlur={() => {
                      if (!draft.trim()) closeAdd()
                    }}
                    placeholder="Escribe una subtarea…"
                    maxLength={200}
                    autoFocus
                    className="w-full bg-transparent text-[0.875rem] font-semibold text-[color:var(--bloomora-text)] placeholder:text-[color:var(--bloomora-text-muted)] outline-none"
                  />
                </label>
                <Button type="submit" size="sm" disabled={!draft.trim() || isAdding}>
                  {isAdding ? '…' : 'Añadir'}
                </Button>
              </form>
            ) : (
              <button
                type="button"
                onClick={() => setAdding(true)}
                className="flex min-h-[55px] w-full items-center gap-[13px] rounded-[13px] border-[1.5px] border-dashed border-[color:var(--bloomora-border-strong)] px-[21px] text-left text-[0.875rem] font-bold text-[color:var(--bloomora-accent)] transition-colors hover:bg-[color:var(--bloomora-surface-1)]"
              >
                <span
                  className="grid size-[21px] shrink-0 place-items-center rounded-full bg-[linear-gradient(135deg,var(--bloomora-btn-from),var(--bloomora-btn-to))] text-[color:var(--bloomora-on-accent)]"
                  aria-hidden
                >
                  <IconPlus />
                </span>
                Agregar subtarea
              </button>
            )}
          </div>
        </div>
      ) : null}
    </div>
  )
}
