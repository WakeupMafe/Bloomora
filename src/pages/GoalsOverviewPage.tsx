import { useCallback, useEffect, useMemo, useRef, useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { Button } from '@/components/ui/Button'
import ConejoBoy from '@/assets/ConejoBoy.png'
import { BloomoraImage } from '@/components/ui/BloomoraImage'
import type { MockGoalRow } from '@/data/dashboardMock'
import { GoalPriorityPicker } from '@/features/goals/GoalPriorityPicker'
import { GoalTrackerGrid } from '@/features/goals/GoalTrackerGrid'
import { MonthNavPill } from '@/features/goals/MonthNavPill'
import { getCompletedDaysForMonth } from '@/features/goals/goalTrackerUtils'
import { TrackerColorMenu } from '@/features/goals/TrackerColorMenu'
import { useBloomoraAlert } from '@/contexts/BloomoraAlertContext'
import { useBloomoraToast } from '@/contexts/BloomoraToastContext'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import {
  useBloomoraGoals,
  useClearGoalsMutation,
  usePendingGoalDays,
  useSetGoalDayMutation,
  useUpdateGoalFieldsMutation,
  useUpdateGoalTrackerColorMutation,
} from '@/hooks/useBloomoraGoals'

type GoalsViewMode = 'lista' | 'tablero' | 'calendario'

function statusClasses(status: MockGoalRow['estado']) {
  if (status === 'Completada')
    return 'bg-[color:var(--bloomora-success-soft)] text-[color:var(--bloomora-success)] ring-[color:var(--bloomora-border)]'
  if (status === 'Pausada')
    return 'bg-[color:var(--bloomora-surface-2)] text-[color:var(--bloomora-text-muted)] ring-[color:var(--bloomora-border)]'
  return 'bg-[color:var(--bloomora-surface-2)] text-[color:var(--bloomora-accent)] ring-[color:var(--bloomora-border)]'
}

const openMetaPill =
  'inline-flex items-center rounded-full bg-[color:var(--bloomora-surface-3)] px-3 py-1.5 text-xs font-bold text-[color:var(--bloomora-text)] ring-1 ring-[color:var(--bloomora-border-strong)] transition hover:brightness-110'

export function GoalsOverviewPage() {
  const navigate = useNavigate()
  const { showToast } = useBloomoraToast()
  const { confirm } = useBloomoraAlert()
  const { cedula } = useUserPhone()
  const { data: goals = [], isLoading } = useBloomoraGoals(cedula)
  const clearGoalsMut = useClearGoalsMutation(cedula)
  const setGoalDay = useSetGoalDayMutation(cedula)
  const pendingByGoal = usePendingGoalDays(cedula)
  const setTrackerMut = useUpdateGoalTrackerColorMutation(cedula)
  const updateGoalFieldsMut = useUpdateGoalFieldsMutation(cedula)

  const [viewYear, setViewYear] = useState(() => new Date().getFullYear())
  const [viewMonthIndex0, setViewMonthIndex0] = useState(
    () => new Date().getMonth(),
  )
  const [viewMode, setViewMode] = useState<GoalsViewMode>('calendario')
  const [menuOpen, setMenuOpen] = useState(false)
  const menuRef = useRef<HTMLDivElement | null>(null)

  useEffect(() => {
    if (!menuOpen) return
    const onDown = (event: MouseEvent) => {
      if (menuRef.current && !menuRef.current.contains(event.target as Node)) {
        setMenuOpen(false)
      }
    }
    const onKey = (event: KeyboardEvent) => {
      if (event.key === 'Escape') setMenuOpen(false)
    }
    document.addEventListener('mousedown', onDown)
    document.addEventListener('keydown', onKey)
    return () => {
      document.removeEventListener('mousedown', onDown)
      document.removeEventListener('keydown', onKey)
    }
  }, [menuOpen])

  const shiftMonth = useCallback((delta: number) => {
    const d = new Date(viewYear, viewMonthIndex0 + delta, 1)
    setViewYear(d.getFullYear())
    setViewMonthIndex0(d.getMonth())
  }, [viewYear, viewMonthIndex0])

  const daysByGoalId = useMemo(() => {
    const map = new Map<string, number[]>()
    for (const goal of goals) {
      map.set(goal.id, getCompletedDaysForMonth(goal, viewYear, viewMonthIndex0))
    }
    return map
  }, [goals, viewYear, viewMonthIndex0])

  const handlePriorityChange = (goalId: string, prioridad: MockGoalRow['prioridad']) => {
    updateGoalFieldsMut.mutate({ goalId, patch: { prioridad } })
  }

  const handleClearGoals = async () => {
    if (goals.length === 0) return
    const ok = await confirm({
      title: '¿Limpiar todas tus metas y sus marcas de progreso?',
      confirmLabel: 'Limpiar',
      tone: 'danger',
    })
    if (!ok) return
    clearGoalsMut.mutate(undefined, {
      onSuccess: () => showToast('Metas limpiadas. Ahora puedes empezar desde cero.'),
    })
  }

  return (
    <div className="app-shell-padding app-shell-padding--goals-wide app-content-fluid mx-auto flex min-h-dvh flex-col gap-5 bg-bloomora-snow pb-12">
      <div className="flex items-start justify-between gap-3">
        <div>
          <h1 className="app-fluid-title font-bold text-bloomora-deep">Metas</h1>
          <p className="mt-1 text-sm text-bloomora-text-muted">
            Organiza y haz seguimiento a tu progreso.
          </p>
        </div>

        {goals.length > 0 ? (
          <div ref={menuRef} className="relative">
            <button
              type="button"
              aria-label="Más opciones de metas"
              aria-expanded={menuOpen}
              onClick={() => setMenuOpen((prev) => !prev)}
              className="inline-flex size-10 items-center justify-center rounded-full bg-[color:var(--bloomora-surface-1)] text-lg font-bold text-[color:var(--bloomora-text)] ring-1 ring-[color:var(--bloomora-border)] transition hover:bg-[color:var(--bloomora-surface-2)]"
            >
              ⋯
            </button>
            {menuOpen ? (
              <div className="absolute right-0 z-30 mt-2 w-56 rounded-2xl bg-[color:var(--bloomora-surface-1)] p-1.5 shadow-bloomora-card ring-1 ring-[color:var(--bloomora-border)]">
                <button
                  type="button"
                  disabled={isLoading || clearGoalsMut.isPending}
                  onClick={() => {
                    setMenuOpen(false)
                    void handleClearGoals()
                  }}
                  className="flex w-full items-center rounded-xl px-3 py-2.5 text-left text-sm font-semibold text-[color:var(--bloomora-danger-fg)] transition hover:bg-[color:var(--bloomora-danger-soft)] disabled:opacity-50"
                >
                  Limpiar todas las metas
                </button>
              </div>
            ) : null}
          </div>
        ) : null}
      </div>

      <nav
        aria-label="Vista de metas"
        className="grid grid-cols-3 gap-1 rounded-full bg-[color:var(--bloomora-surface-2)] p-1 ring-1 ring-[color:var(--bloomora-border)]"
      >
        {(['lista', 'tablero', 'calendario'] as const).map((mode) => (
          <button
            key={mode}
            type="button"
            onClick={() => setViewMode(mode)}
            className={`rounded-full px-3 py-2 text-center text-sm font-semibold transition ${
              viewMode === mode
                ? 'bg-[color:var(--bloomora-accent-bg)] text-[color:var(--bloomora-accent-on)] shadow-sm'
                : 'bg-transparent text-[color:var(--bloomora-text-muted)] hover:text-[color:var(--bloomora-text)]'
            }`}
          >
            {mode[0].toUpperCase() + mode.slice(1)}
          </button>
        ))}
      </nav>

      <div className="flex items-center justify-center">
        <MonthNavPill
          className="mb-0"
          year={viewYear}
          monthIndex0={viewMonthIndex0}
          onPrev={() => shiftMonth(-1)}
          onNext={() => shiftMonth(1)}
          compact
        />
      </div>

      <div className="flex flex-col gap-10">
        {isLoading ? (
          <p className="text-center text-bloomora-text-muted">Cargando…</p>
        ) : null}
        {!isLoading && goals.length === 0 ? (
          <section className="mx-auto w-full max-w-2xl rounded-[26px] bg-[color:var(--bloomora-surface-1)] p-6 text-center shadow-bloomora-card ring-1 ring-[color:var(--bloomora-border)] sm:p-8">
            <BloomoraImage
              src={ConejoBoy}
              alt="Conejito Bloomora"
              size="full"
              className="mx-auto mb-4 h-28 w-28 rounded-full object-cover ring-2 ring-[color:var(--bloomora-border)] shadow-[0_10px_30px_rgba(124,107,181,0.2)] sm:h-32 sm:w-32"
            />
            <h2 className="text-xl font-bold text-[color:var(--bloomora-text)]">
              ¿Estás lista para empezar a progresar?
            </h2>
            <p className="mt-1.5 text-sm text-[color:var(--bloomora-text-muted)]">
              Crea tu primera meta y empieza a llenar tu calendario.
            </p>
            <div className="mt-5">
              <Button type="button" size="md" onClick={() => navigate('/app/goals/new')}>
                Crear metas
              </Button>
            </div>
          </section>
        ) : null}
        {!isLoading && viewMode === 'lista' ? (
          <div className="space-y-3">
            {goals.map((goal) => (
              <article
                key={goal.id}
                className="rounded-[18px] bg-[color:var(--bloomora-surface-1)] p-4 shadow-bloomora-card ring-1 ring-[color:var(--bloomora-border)]"
              >
                <div className="flex flex-wrap items-start justify-between gap-3">
                  <div>
                    <h2 className="text-lg font-bold text-[color:var(--bloomora-text)]">{goal.title}</h2>
                    <p className="mt-1 text-sm text-[color:var(--bloomora-text-muted)]">{goal.categoria}</p>
                    <p className="mt-1 text-sm font-semibold text-[color:var(--bloomora-text)]">
                      {(daysByGoalId.get(goal.id) ?? []).length} / {goal.objetivo} días
                    </p>
                    <p className="mt-1 text-xs font-medium text-[color:var(--bloomora-accent)]">
                      🔥 {goal.streak} {goal.streak === 1 ? 'dia seguido' : 'dias seguidos'}
                    </p>
                  </div>
                  <div className="flex flex-wrap items-center gap-2">
                    <GoalPriorityPicker
                      value={goal.prioridad}
                      onChange={(p) => handlePriorityChange(goal.id, p)}
                      disabled={
                        updateGoalFieldsMut.isPending &&
                        updateGoalFieldsMut.variables?.goalId === goal.id
                      }
                    />
                    <span className={`rounded-full px-2.5 py-1 text-xs font-semibold ring-1 ${statusClasses(goal.estado)}`}>
                      {goal.estado}
                    </span>
                    <Link
                      to={`/app/goals/${goal.id}/tracker`}
                      className={openMetaPill}
                    >
                      Ver detalle →
                    </Link>
                  </div>
                </div>
              </article>
            ))}
          </div>
        ) : null}

        {!isLoading && viewMode === 'tablero' ? (
          <div className="grid grid-cols-1 gap-4 md:grid-cols-2 xl:grid-cols-3">
            {goals.map((goal) => (
              <article
                key={goal.id}
                className="rounded-[20px] bg-[color:var(--bloomora-surface-1)] p-4 ring-1 ring-[color:var(--bloomora-border)]"
              >
                <div className="flex items-start justify-between gap-2">
                  <h2 className="text-base font-bold text-[color:var(--bloomora-text)]">{goal.title}</h2>
                  <span className={`rounded-full px-2 py-0.5 text-[11px] font-semibold ring-1 ${statusClasses(goal.estado)}`}>
                    {goal.estado}
                  </span>
                </div>
                <div className="mt-2 flex flex-wrap items-center gap-2">
                  <p className="text-sm text-[color:var(--bloomora-text-muted)]">{goal.categoria}</p>
                  <GoalPriorityPicker
                    value={goal.prioridad}
                    onChange={(p) => handlePriorityChange(goal.id, p)}
                    disabled={
                      updateGoalFieldsMut.isPending &&
                      updateGoalFieldsMut.variables?.goalId === goal.id
                    }
                  />
                </div>
                <p className="mt-1 text-sm font-semibold text-[color:var(--bloomora-text)]">{(daysByGoalId.get(goal.id) ?? []).length} / {goal.objetivo} días</p>
                <div className="mt-2 flex items-center justify-between">
                  <span className="text-xs font-medium text-[color:var(--bloomora-accent)]">
                    🔥 {goal.streak} {goal.streak === 1 ? 'dia' : 'dias'} seguidos
                  </span>
                  <Link
                    to={`/app/goals/${goal.id}/tracker`}
                    className={openMetaPill}
                  >
                    Abrir →
                  </Link>
                </div>
              </article>
            ))}
          </div>
        ) : null}

        {!isLoading && viewMode === 'calendario'
          ? goals.map((goal) => {
              const completedDays = daysByGoalId.get(goal.id) ?? []
              const progressPct = Math.min(
                100,
                Math.round(
                  (completedDays.length / Math.max(1, goal.objetivo || 1)) * 100,
                ),
              )
              return (
                <section
                  key={goal.id}
                  className="flex flex-col gap-3.5 rounded-[24px] bg-[color:var(--bloomora-surface-1)] p-5 shadow-bloomora-card ring-1 ring-[color:var(--bloomora-border)]"
                >
                  <div className="flex items-start justify-between gap-3">
                    <div className="min-w-0">
                      <h2 className="text-[17px] font-bold leading-snug tracking-tight text-[color:var(--bloomora-text)]">
                        {goal.title}
                      </h2>
                      <p className="mt-1 flex flex-wrap items-center gap-x-1.5 gap-y-0.5 text-xs font-medium text-[color:var(--bloomora-text-muted)]">
                        <span>{goal.categoria}</span>
                        <span aria-hidden="true">·</span>
                        <span>
                          {completedDays.length} / {goal.objetivo} días
                        </span>
                        <span aria-hidden="true">·</span>
                        <span>
                          🔥 {goal.streak} {goal.streak === 1 ? 'día' : 'días'}
                        </span>
                      </p>
                    </div>
                    <Link
                      to={`/app/goals/${goal.id}/tracker`}
                      className="inline-flex shrink-0 items-center gap-1 rounded-full bg-[color:var(--bloomora-surface-2)] px-3 py-1.5 text-xs font-semibold text-[color:var(--bloomora-text)] ring-1 ring-[color:var(--bloomora-border)] transition hover:bg-[color:var(--bloomora-surface-3)]"
                    >
                      Abrir →
                    </Link>
                  </div>

                  <div
                    className="h-[3px] w-full overflow-hidden rounded-full bg-[color:var(--bloomora-surface-2)]"
                    aria-hidden="true"
                  >
                    <div
                      className="h-full rounded-full bg-[color:var(--bloomora-accent-bg)] transition-[width] duration-300"
                      style={{ width: `${Math.max(progressPct, completedDays.length > 0 ? 6 : 0)}%` }}
                    />
                  </div>

                  <div className="flex flex-wrap items-center justify-between gap-2">
                    <GoalPriorityPicker
                      value={goal.prioridad}
                      onChange={(p) => handlePriorityChange(goal.id, p)}
                      disabled={
                        updateGoalFieldsMut.isPending &&
                        updateGoalFieldsMut.variables?.goalId === goal.id
                      }
                    />
                    <TrackerColorMenu
                      compact
                      value={goal.trackerColorId}
                      accent={goal.accent}
                      onChange={(id) =>
                        setTrackerMut.mutate({ goalId: goal.id, trackerColorId: id })
                      }
                    />
                  </div>

                  <GoalTrackerGrid
                    compact
                    showMonthBanner={false}
                    year={viewYear}
                    monthIndex0={viewMonthIndex0}
                    accent={goal.accent}
                    trackerColorId={goal.trackerColorId}
                    minAllowedDate={goal.fecha_inicio}
                    completedDays={completedDays}
                    pendingDays={pendingByGoal.get(goal.id)}
                    onToggleDay={(day, done) =>
                      setGoalDay.mutate({
                        goalId: goal.id,
                        year: viewYear,
                        monthIndex0: viewMonthIndex0,
                        day,
                        done,
                      })
                    }
                  />
                </section>
              )
            })
          : null}
      </div>
    </div>
  )
}
