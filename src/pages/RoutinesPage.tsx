import { useMemo, useState } from 'react'
import { useSearchParams } from 'react-router-dom'
import { DashboardCard } from '@/components/dashboard/DashboardCard'
import { BloomoraConfirmDialog } from '@/components/ui/BloomoraConfirmDialog'
import { Button } from '@/components/ui/Button'
import { useBloomoraToast } from '@/contexts/BloomoraToastContext'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import { DashboardGreeting } from '@/features/dashboard/DashboardGreeting'
import { RutinaDayItemRow } from '@/features/rutinas/RutinaDayItemRow'
import { RutinaFormModal } from '@/features/rutinas/RutinaFormModal'
import {
  WEEKDAY_SHORT,
  describeRange,
  describeRutina,
  formatDateKeyLong,
  indexOccurrences,
  isoWeekday,
  itemsForDay,
} from '@/features/rutinas/rutinaRecurrence'
import { useProPaywall } from '@/features/pro/ProPaywallContext'
import { FREE_LIMITS, useBloomoraPro } from '@/hooks/useBloomoraPro'
import { useRutinaMutations, useRutinaOccurrences, useRutinas } from '@/hooks/useRutinas'
import { messageFromSupabaseError } from '@/lib/supabaseError'
import type { RutinaInput, RutinaRow } from '@/types/rutinas'
import {
  addDaysToDateKey,
  formatYearMonthLabel,
  toDateKeyLocal,
  toYearMonthLocal,
  yearMonthDateBounds,
} from '@/utils/agendaTime'
import { cn } from '@/utils/cn'

type RoutinesView = 'lista' | 'calendario'

const segmentOn =
  'bg-[linear-gradient(135deg,var(--bloomora-btn-from),var(--bloomora-btn-to))] text-[color:var(--bloomora-on-accent)] shadow-sm'
const badgeClass =
  'inline-flex items-center gap-1 rounded-pill bg-bloomora-lavender-50 px-2.5 py-1 text-bloomora-violet'

function shiftMonth(ym: string, delta: number): string {
  const [y, m] = ym.split('-').map(Number)
  return toYearMonthLocal(new Date(y, m - 1 + delta, 1))
}

function remindersLabel(r: RutinaRow): string {
  return [
    r.remind_before && 'Día antes',
    r.remind_same_day && 'El día',
    r.remind_after && 'Día después',
  ]
    .filter(Boolean)
    .join(' · ')
}

export function RoutinesPage() {
  const { cedula } = useUserPhone()
  const { isPro } = useBloomoraPro()
  const { openPaywall } = useProPaywall()
  const { showToast } = useBloomoraToast()
  const [searchParams, setSearchParams] = useSearchParams()
  const { data: rutinas = [], isLoading } = useRutinas(cedula)
  const { createRutina, editRutina, removeRutina } = useRutinaMutations(cedula)

  const todayKey = toDateKeyLocal(new Date())
  const [view, setView] = useState<RoutinesView>(() =>
    searchParams.get('vista') === 'calendario' ? 'calendario' : 'lista',
  )
  const [formOpen, setFormOpen] = useState(() => searchParams.get('nueva') === '1')
  const [editing, setEditing] = useState<RutinaRow | null>(null)
  const [toDelete, setToDelete] = useState<RutinaRow | null>(null)
  const [monthKey, setMonthKey] = useState(() => todayKey.slice(0, 7))
  const [selectedDay, setSelectedDay] = useState(todayKey)

  const { start, end } = yearMonthDateBounds(monthKey)
  const { data: occurrences = [] } = useRutinaOccurrences(
    cedula,
    addDaysToDateKey(start, -6),
    end,
  )
  const occMap = useMemo(() => indexOccurrences(occurrences), [occurrences])
  const leadingBlanks = isoWeekday(start) - 1
  const monthDays = useMemo(() => {
    const count = Number(end.slice(8, 10))
    return Array.from({ length: count }, (_, i) => `${monthKey}-${String(i + 1).padStart(2, '0')}`)
  }, [monthKey, end])
  const selectedItems = useMemo(
    () => itemsForDay(rutinas, occMap, selectedDay, { includeFlexible: true }),
    [rutinas, occMap, selectedDay],
  )

  const onError = (err: unknown) => showToast(messageFromSupabaseError(err))

  const openNew = () => {
    if (!isPro && rutinas.length >= FREE_LIMITS.routines) {
      openPaywall('routines')
      return
    }
    setEditing(null)
    setFormOpen(true)
  }
  const openEdit = (r: RutinaRow) => {
    setEditing(r)
    setFormOpen(true)
  }
  const closeForm = () => {
    setFormOpen(false)
    setEditing(null)
    if (searchParams.has('nueva')) {
      const next = new URLSearchParams(searchParams)
      next.delete('nueva')
      setSearchParams(next, { replace: true })
    }
  }
  const handleSubmit = (input: RutinaInput) => {
    const isAndrew =
      typeof document !== 'undefined' &&
      document.documentElement.getAttribute('data-bloomora-theme-id') === 'andrew'

    if (editing) {
      editRutina.mutate(
        { id: editing.id, patch: input },
        {
          onSuccess: () => {
            showToast(isAndrew ? 'Rutina actualizada' : 'Rutina actualizada 🌸')
            closeForm()
          },
          onError,
        },
      )
    } else {
      if (!isPro && rutinas.length >= FREE_LIMITS.routines) {
        closeForm()
        openPaywall('routines')
        return
      }
      createRutina.mutate(input, {
        onSuccess: () => {
          showToast(isAndrew ? 'Rutina creada' : 'Rutina creada 🌸')
          closeForm()
        },
        onError,
      })
    }
  }
  const changeMonth = (delta: number) => {
    const next = shiftMonth(monthKey, delta)
    setMonthKey(next)
    setSelectedDay(next === todayKey.slice(0, 7) ? todayKey : `${next}-01`)
  }

  return (
    <main className="app-shell-padding--dashboard mx-auto w-full max-w-[1184px]">
      <DashboardGreeting title="Rutinas y calendario" />

      <div className="mb-5 flex flex-wrap items-center justify-between gap-3">
        <div
          role="tablist"
          aria-label="Vista de rutinas"
          className="inline-flex rounded-pill border border-bloomora-line bg-bloomora-white p-1"
        >
          {(['lista', 'calendario'] as const).map((v) => (
            <button
              key={v}
              type="button"
              role="tab"
              aria-selected={view === v}
              onClick={() => setView(v)}
              className={cn(
                'min-h-9 rounded-pill px-4 text-sm font-bold transition',
                view === v ? segmentOn : 'text-bloomora-violet hover:bg-bloomora-lavender-50',
              )}
            >
              {v === 'lista' ? 'Lista' : 'Calendario'}
            </button>
          ))}
        </div>
        <Button onClick={openNew}>+ Nueva rutina</Button>
      </div>

      {isLoading ? (
        <p className="py-10 text-center text-sm font-semibold text-bloomora-text-muted">
          Cargando rutinas…
        </p>
      ) : rutinas.length === 0 ? (
        <DashboardCard className="items-center gap-3 p-[clamp(1.5rem,5vw,2.5rem)] text-center">
          <span className="text-4xl" aria-hidden>
            🗓️
          </span>
          <h2 className="text-lg font-bold text-bloomora-deep">Aún no tienes rutinas</h2>
          <p className="max-w-[28rem] text-sm text-bloomora-text-muted">
            Ej: clase de inglés lunes, miércoles y viernes de 7 a 9, limpiarle los dientes a
            Lucka los jueves o bañarlo una vez al mes.
          </p>
          <Button onClick={openNew}>Crear mi primera rutina</Button>
        </DashboardCard>
      ) : view === 'lista' ? (
        <ul className="grid grid-cols-[repeat(auto-fill,minmax(min(100%,18rem),1fr))] gap-4">
          {rutinas.map((r) => (
            <li key={r.id} className="min-w-0">
              <DashboardCard
                as="div"
                className={cn('h-full gap-3 p-5', !r.is_active && 'opacity-60')}
              >
                <div className="flex items-start gap-3">
                  <span
                    className="grid size-12 shrink-0 place-items-center rounded-2xl bg-bloomora-blush text-2xl text-bloomora-deep"
                    aria-hidden
                  >
                    {r.emoji ? (
                      r.emoji
                    ) : (
                      <>
                        <span className="[[data-bloomora-theme-id='andrew']_&]:hidden">
                          🌸
                        </span>
                        <svg
                          viewBox="0 0 24 24"
                          fill="none"
                          stroke="currentColor"
                          strokeWidth="1.9"
                          strokeLinecap="round"
                          strokeLinejoin="round"
                          className="hidden size-5 [[data-bloomora-theme-id='andrew']_&]:block"
                        >
                          <rect x="3.5" y="4.5" width="17" height="16" rx="3" />
                          <path d="M8 2.75v3.5M16 2.75v3.5M3.5 9.5h17" />
                          <path d="M8.5 14h2.5M13.5 14h2M8.5 17.25h4" />
                        </svg>
                      </>
                    )}
                  </span>
                  <div className="min-w-0 flex-1">
                    <h3 className="text-base font-bold text-bloomora-deep [overflow-wrap:anywhere]">
                      {r.title}
                    </h3>
                    <p className="mt-0.5 text-sm font-medium text-bloomora-violet">
                      {describeRutina(r)}
                    </p>
                    <p className="mt-0.5 text-xs text-bloomora-text-muted">{describeRange(r)}</p>
                  </div>
                </div>
                <div className="flex flex-wrap gap-1.5 text-xs font-bold">
                  {!r.is_active ? <span className={badgeClass}>⏸ Pausada</span> : null}
                  {remindersLabel(r) ? (
                    <span className={badgeClass}>🔔 {remindersLabel(r)}</span>
                  ) : null}
                  {r.auto_to_hoy ? <span className={badgeClass}>➕ Auto a Hoy</span> : null}
                </div>
                <div className="mt-auto flex flex-wrap gap-2">
                  <Button size="sm" variant="secondary" onClick={() => openEdit(r)}>
                    Editar
                  </Button>
                  <Button
                    size="sm"
                    variant="outline"
                    disabled={editRutina.isPending}
                    onClick={() =>
                      editRutina.mutate(
                        { id: r.id, patch: { is_active: !r.is_active } },
                        {
                          onSuccess: () =>
                            showToast(r.is_active ? 'Rutina pausada' : 'Rutina reanudada'),
                          onError,
                        },
                      )
                    }
                  >
                    {r.is_active ? 'Pausar' : 'Reanudar'}
                  </Button>
                  <Button
                    size="sm"
                    variant="ghost"
                    className="text-rose-600"
                    onClick={() => setToDelete(r)}
                  >
                    Eliminar
                  </Button>
                </div>
              </DashboardCard>
            </li>
          ))}
        </ul>
      ) : (
        <div className="grid grid-cols-[repeat(auto-fit,minmax(min(100%,24rem),1fr))] items-start gap-4">
          <DashboardCard className="gap-4 p-[clamp(0.875rem,3vw,1.5rem)]">
            <div className="flex items-center justify-between gap-2">
              <Button size="sm" variant="ghost" aria-label="Mes anterior" onClick={() => changeMonth(-1)}>
                ‹
              </Button>
              <h2 className="text-lg font-bold text-bloomora-deep">
                {formatYearMonthLabel(monthKey)} {monthKey.slice(0, 4)}
              </h2>
              <Button size="sm" variant="ghost" aria-label="Mes siguiente" onClick={() => changeMonth(1)}>
                ›
              </Button>
            </div>
            <div className="grid grid-cols-7 gap-[clamp(0.2rem,1vw,0.5rem)] text-center">
              {WEEKDAY_SHORT.map((d) => (
                <span key={d} className="text-[0.6875rem] font-bold uppercase text-bloomora-text-muted">
                  {d}
                </span>
              ))}
              {Array.from({ length: leadingBlanks }, (_, i) => (
                <span key={`blank-${i}`} aria-hidden />
              ))}
              {monthDays.map((key) => {
                const items = itemsForDay(rutinas, occMap, key)
                const selected = key === selectedDay
                return (
                  <button
                    key={key}
                    type="button"
                    aria-pressed={selected}
                    aria-label={`${formatDateKeyLong(key)}: ${items.length} rutinas`}
                    onClick={() => setSelectedDay(key)}
                    className={cn(
                      'flex min-h-[clamp(2.75rem,9vw,5rem)] min-w-0 flex-col items-center gap-0.5 rounded-2xl border p-[clamp(0.125rem,0.8vw,0.375rem)] text-[clamp(0.75rem,2.4vw,0.9375rem)] font-bold transition',
                      selected
                        ? cn('border-transparent', segmentOn)
                        : 'border-bloomora-line bg-bloomora-white text-bloomora-deep hover:bg-bloomora-blush',
                      key === todayKey && !selected && 'ring-2 ring-bloomora-rose',
                    )}
                  >
                    <span>{Number(key.slice(8, 10))}</span>
                    {items.length > 0 ? (
                      <span
                        className="mt-0.5 flex flex-wrap items-center justify-center gap-1 text-[clamp(0.55rem,1.9vw,0.8rem)] leading-none"
                        aria-hidden
                      >
                        {items.slice(0, 3).map((i) =>
                          i.rutina.emoji ? (
                            <span key={i.rutina.id}>{i.rutina.emoji}</span>
                          ) : (
                            <span
                              key={i.rutina.id}
                              className="inline-block size-[8px] rounded-full bg-current"
                            />
                          ),
                        )}
                        {items.length > 3 ? <span>+{items.length - 3}</span> : null}
                      </span>
                    ) : null}
                  </button>
                )
              })}
            </div>
          </DashboardCard>

          <DashboardCard className="gap-3 p-[clamp(0.875rem,3vw,1.5rem)]">
            <h2 className="text-lg font-bold text-bloomora-deep">{formatDateKeyLong(selectedDay)}</h2>
            {selectedItems.length === 0 ? (
              <p className="text-sm text-bloomora-text-muted">No hay rutinas este día 🌿</p>
            ) : (
              <ul className="grid gap-2">
                {selectedItems.map((item) => (
                  <RutinaDayItemRow
                    key={`${item.rutina.id}-${item.occurrenceDate}`}
                    item={item}
                    dayKey={selectedDay}
                    cedula={cedula}
                  />
                ))}
              </ul>
            )}
          </DashboardCard>
        </div>
      )}

      {formOpen ? (
        <RutinaFormModal
          key={editing?.id ?? 'nueva'}
          initial={editing}
          isPending={createRutina.isPending || editRutina.isPending}
          onClose={closeForm}
          onSubmit={handleSubmit}
        />
      ) : null}

      <BloomoraConfirmDialog
        open={toDelete != null}
        title={`¿Eliminar «${toDelete?.title ?? ''}»?`}
        description="Se borra la rutina y su historial. Las tareas que ya llevaste a Hoy se quedan."
        confirmLabel="Sí, eliminar"
        tone="danger"
        isPending={removeRutina.isPending}
        onCancel={() => setToDelete(null)}
        onConfirm={() => {
          if (!toDelete) return
          removeRutina.mutate(toDelete.id, {
            onSuccess: () => {
              showToast('Rutina eliminada')
              setToDelete(null)
            },
            onError,
          })
        }}
      />
    </main>
  )
}
