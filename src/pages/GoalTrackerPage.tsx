import { useCallback, useEffect, useId, useMemo, useRef, useState } from 'react'
import { createPortal } from 'react-dom'
import { useNavigate, useParams, useSearchParams } from 'react-router-dom'
import { BackButton } from '@/components/navigation/BackButton'
import { Button } from '@/components/ui/Button'
import { GoalHealthStepsModal } from '@/features/goals/GoalHealthStepsModal'
import { GoalReminderEditor } from '@/features/goals/GoalReminderEditor'
import { GoalTrackerPanel } from '@/features/goals/GoalTrackerPanel'
import { GoalWidgetModal } from '@/features/goals/GoalWidgetModal'
import { TrackerColorMenu } from '@/features/goals/TrackerColorMenu'
import { getCompletedDaysForMonth } from '@/features/goals/goalTrackerUtils'
import { ShareAchievementCelebrate } from '@/features/share-achievement/ShareAchievementCelebrate'
import { ShareAchievementModal } from '@/features/share-achievement/ShareAchievementModal'
import {
  buildShareStats,
  detectStreakMilestoneCrossed,
  shareStorageKey,
} from '@/features/share-achievement/shareAchievementStats'
import type { ShareMilestoneKind } from '@/features/share-achievement/shareAchievementTypes'
import { useGoalTaskTemplates } from '@/hooks/useGoalTaskTemplates'
import { useBloomoraProfile } from '@/hooks/useBloomoraProfile'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import { useBloomoraAlert } from '@/contexts/BloomoraAlertContext'
import { useGoalMeasure } from '@/contexts/GoalMeasureContext'
import {
  CHECK_MEASURE,
  DEFAULT_DAILY_TARGET,
  goalDateKey,
  needsMeasure,
  type GoalMeasureDirection,
} from '@/features/goals/goalMeasure'
import { cn } from '@/utils/cn'
import {
  useBloomoraGoals,
  usePendingGoalDays,
  useDeleteGoalMutation,
  useSetGoalDayMutation,
  useUpdateGoalFieldsMutation,
  useUpdateGoalTrackerColorMutation,
} from '@/hooks/useBloomoraGoals'
import {
  mockProfileFirstName,
} from '@/data/dashboardMock'
import { canLinkHealthSteps, readHealthStepsLink } from '@/lib/health/nativeHealthSteps'
import { isBloomoraNativeApp } from '@/lib/nativePlatform'
import { profileFirstName } from '@/lib/profileAvatarSrc'
import { syncGoalWidgetSnapshot } from '@/lib/widgets/nativeGoalWidget'
import { minutesFromTimeInput, toTimeInputValue } from '@/utils/agendaTime'

const GOAL_ONBOARDING_KEY = 'bloomora-goal-onboarding-v1'

/** Formato es-CO: `10.000` = diez mil, `2,5` = dos y medio. `null` si no es mayor que 0. */
function parseDailyTarget(raw: string): number | null {
  const text = raw.trim()
  const normalized = /^[1-9]\d{0,2}(\.\d{3})+(,\d+)?$/.test(text)
    ? text.replace(/\./g, '')
    : text
  const n = Number(normalized.replace(',', '.'))
  return Number.isFinite(n) && n > 0 ? n : null
}

export function GoalTrackerPage() {
  const { goalId } = useParams<{ goalId: string }>()
  const navigate = useNavigate()
  const { confirm } = useBloomoraAlert()
  const { cedula, phone } = useUserPhone()
  const { data: profile } = useBloomoraProfile(phone)
  const firstName = profileFirstName(profile ?? undefined, mockProfileFirstName)
  const { isTemplate, toggleTemplate } = useGoalTaskTemplates(cedula)
  const { data: goals = [], isLoading } = useBloomoraGoals(cedula)
  const setGoalDay = useSetGoalDayMutation(cedula)
  const { askMeasure } = useGoalMeasure()
  const pendingByGoal = usePendingGoalDays(cedula)
  const setTrackerMut = useUpdateGoalTrackerColorMutation(cedula)
  const updateFieldsMut = useUpdateGoalFieldsMutation(cedula)
  const deleteGoalMut = useDeleteGoalMutation(cedula)

  const goal = goals.find((g) => g.id === goalId)
  const [searchParams, setSearchParams] = useSearchParams()
  const [optionsOpen, setOptionsOpen] = useState(false)
  const optionsRef = useRef<HTMLDivElement | null>(null)

  useEffect(() => {
    if (!optionsOpen) return
    const onDown = (event: MouseEvent) => {
      if (
        optionsRef.current &&
        !optionsRef.current.contains(event.target as Node)
      ) {
        setOptionsOpen(false)
      }
    }
    const onKey = (event: KeyboardEvent) => {
      if (event.key === 'Escape') setOptionsOpen(false)
    }
    document.addEventListener('mousedown', onDown)
    document.addEventListener('keydown', onKey)
    return () => {
      document.removeEventListener('mousedown', onDown)
      document.removeEventListener('keydown', onKey)
    }
  }, [optionsOpen])
  const [reminderFeedback, setReminderFeedback] = useState<{
    kind: 'ok' | 'err'
    text: string
  } | null>(null)
  useEffect(() => {
    if (!reminderFeedback) return
    const timer = window.setTimeout(() => setReminderFeedback(null), 4000)
    return () => window.clearTimeout(timer)
  }, [reminderFeedback])
  const [onboardingDismissed, setOnboardingDismissed] = useState(() => {
    try {
      return localStorage.getItem(GOAL_ONBOARDING_KEY) === '1'
    } catch {
      return false
    }
  })
  const [viewYear, setViewYear] = useState(() => new Date().getFullYear())
  const [viewMonthIndex0, setViewMonthIndex0] = useState(
    () => new Date().getMonth(),
  )
  const [titleDraft, setTitleDraft] = useState('')
  const [editingTitle, setEditingTitle] = useState(false)
  const [shareOpen, setShareOpen] = useState(false)
  const [celebrateKind, setCelebrateKind] = useState<ShareMilestoneKind | null>(
    null,
  )
  const [shareInitialKind, setShareInitialKind] = useState<
    ShareMilestoneKind | undefined
  >()
  const [measureConfigOpen, setMeasureConfigOpen] = useState(false)
  const [measureEnabled, setMeasureEnabled] = useState(false)
  const [measureTarget, setMeasureTarget] = useState('')
  const [measureUnit, setMeasureUnit] = useState('')
  const [measureDirection, setMeasureDirection] =
    useState<GoalMeasureDirection>('min')
  const measureConfigTitleId = useId()
  const [widgetModalOpen, setWidgetModalOpen] = useState(false)
  const closeWidgetModal = useCallback(() => setWidgetModalOpen(false), [])
  const [healthModalOpen, setHealthModalOpen] = useState(false)
  const closeHealthModal = useCallback(() => setHealthModalOpen(false), [])

  useEffect(() => {
    if (goal) setTitleDraft(goal.title)
  }, [goal])

  /* APK: mantiene al día los widgets de esta meta. El tema lo reenvía startGoalWidgetThemeSync. */
  useEffect(() => {
    void syncGoalWidgetSnapshot(goal)
  }, [goal])

  const shiftMonth = useCallback((delta: number) => {
    const d = new Date(viewYear, viewMonthIndex0 + delta, 1)
    setViewYear(d.getFullYear())
    setViewMonthIndex0(d.getMonth())
  }, [viewYear, viewMonthIndex0])

  const completedDays = useMemo(
    () =>
      goal
        ? getCompletedDaysForMonth(goal, viewYear, viewMonthIndex0)
        : [],
    [goal, viewYear, viewMonthIndex0],
  )

  const dismissOnboarding = () => {
    setOnboardingDismissed(true)
    try {
      localStorage.setItem(GOAL_ONBOARDING_KEY, '1')
    } catch {
      /* ignorar */
    }
    if (searchParams.get('nueva') === '1') {
      const next = new URLSearchParams(searchParams)
      next.delete('nueva')
      setSearchParams(next, { replace: true })
    }
  }

  const handleToggleDay = async (day: number, done: boolean) => {
    if (!goal) return
    let value = null
    if (done && needsMeasure(goal)) {
      value = await askMeasure(goal, {
        dateKey: goalDateKey(viewYear, viewMonthIndex0, day),
      })
      if (!value) return
    }
    if (done && !onboardingDismissed) dismissOnboarding()
    const before = getCompletedDaysForMonth(goal, viewYear, viewMonthIndex0)
    const after = done
      ? [...before, day].sort((a, b) => a - b)
      : before.filter((d) => d !== day)

    setGoalDay.mutate({
      goalId: goal.id,
      year: viewYear,
      monthIndex0: viewMonthIndex0,
      day,
      done,
      value,
    })

    if (!done) return

    const crossed = detectStreakMilestoneCrossed(
      before,
      after,
      viewYear,
      viewMonthIndex0,
    )
    if (!crossed) return

    const key = shareStorageKey(goal.id, crossed, viewYear, viewMonthIndex0)
    try {
      if (localStorage.getItem(key) === '1') return
      localStorage.setItem(key, '1')
    } catch {
      /* ignorar */
    }
    setCelebrateKind(crossed)
  }

  const handleEditDayValue = async (dateKey: string) => {
    if (!goal) return
    const value = await askMeasure(goal, { dateKey })
    if (!value) return
    const match = /^(\d{4})-(\d{2})-(\d{2})$/.exec(dateKey)
    if (!match) return
    const year = Number(match[1])
    const monthIndex0 = Number(match[2]) - 1
    const day = Number(match[3])
    if (year === viewYear && monthIndex0 === viewMonthIndex0 && !onboardingDismissed) {
      dismissOnboarding()
    }
    setGoalDay.mutate({
      goalId: goal.id,
      year,
      monthIndex0,
      day,
      done: true,
      value,
    })
  }

  const openMeasureConfig = () => {
    if (!goal) return
    const measure = goal.measure ?? CHECK_MEASURE
    const enabled = measure.kind === 'amount' || measure.kind === 'macros'
    setMeasureEnabled(enabled)
    setMeasureTarget(
      measure.dailyTarget != null && measure.dailyTarget > 0
        ? String(measure.dailyTarget).replace('.', ',')
        : '',
    )
    setMeasureUnit(measure.unit ?? (measure.kind === 'macros' ? 'g' : ''))
    setMeasureDirection(measure.direction === 'max' ? 'max' : 'min')
    setMeasureConfigOpen(true)
    setOptionsOpen(false)
  }

  const saveMeasureConfig = () => {
    if (!goal) return
    if (!measureEnabled) {
      updateFieldsMut.mutate(
        {
          goalId: goal.id,
          patch: {
            measure_kind: 'check',
            measure_unit: null,
            daily_target: null,
            measure_direction: 'min',
          },
        },
        { onSuccess: () => setMeasureConfigOpen(false) },
      )
      return
    }
    const unit = measureUnit.trim()
    const target = parseDailyTarget(measureTarget)
    if (!unit || target == null) return
    updateFieldsMut.mutate(
      {
        goalId: goal.id,
        patch: {
          measure_kind: 'amount',
          measure_unit: unit,
          daily_target: target,
          measure_direction: measureDirection,
        },
      },
      { onSuccess: () => setMeasureConfigOpen(false) },
    )
  }

  if (isLoading) {
    return (
      <div className="app-shell-padding app-content-fluid mx-auto py-12">
        <p className="text-bloomora-text-muted">Cargando…</p>
      </div>
    )
  }

  if (!goal) {
    return (
      <div className="app-shell-padding app-content-fluid mx-auto">
        <p className="text-bloomora-text-muted">Meta no encontrada.</p>
        <BackButton
          parentTo="/app/goals/overview"
          parentLabel="Metas"
          className="mt-4"
        />
      </div>
    )
  }

  const handleDeleteGoal = async () => {
    const ok = await confirm({
      title: '¿Eliminar esta meta?',
      confirmLabel: 'Eliminar',
      tone: 'danger',
    })
    if (!ok) return
    if (isTemplate(goal.id)) toggleTemplate(goal.id)
    deleteGoalMut.mutate(goal.id)
    navigate('/app/goals/overview')
  }

  const saveTitle = () => {
    const t = titleDraft.trim()
    if (!t || t === goal.title) {
      setEditingTitle(false)
      setTitleDraft(goal.title)
      return
    }
    updateFieldsMut.mutate(
      { goalId: goal.id, patch: { title: t } },
      {
        onSettled: () => setEditingTitle(false),
      },
    )
  }

  const celebrateStats =
    celebrateKind != null
      ? buildShareStats(goal, celebrateKind, viewYear, viewMonthIndex0)
      : null

  return (
    <div className="bloomora-goal-tracker-page app-shell-padding app-content-fluid mx-auto flex min-h-dvh flex-col gap-6 bg-bloomora-snow pb-16">
      <header className="flex items-center justify-between gap-3">
        <div className="flex min-w-0 items-center gap-3">
          <BackButton parentTo="/app/goals/overview" parentLabel="Metas" />
          <div className="min-w-0">
            <h1 className="min-w-0 truncate text-lg font-bold text-bloomora-deep">
              {goal.title}
            </h1>
            {goal.description?.trim() ? (
              <p className="mt-1 text-xs italic text-bloomora-violet/85">
                “{goal.description.trim()}”
              </p>
            ) : null}
          </div>
        </div>

        <div ref={optionsRef} className="relative shrink-0">
          <button
            type="button"
            aria-label="Opciones de la meta"
            aria-expanded={optionsOpen}
            aria-haspopup="menu"
            onClick={() => setOptionsOpen((prev) => !prev)}
            className="inline-flex size-10 items-center justify-center rounded-full bg-bloomora-white text-bloomora-deep shadow-sm ring-1 ring-[color:var(--bloomora-border)] transition hover:bg-bloomora-blush focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-bloomora-violet"
          >
            <svg
              viewBox="0 0 24 24"
              fill="currentColor"
              className="size-5"
              aria-hidden
            >
              <circle cx="5" cy="12" r="1.8" />
              <circle cx="12" cy="12" r="1.8" />
              <circle cx="19" cy="12" r="1.8" />
            </svg>
          </button>

          {optionsOpen ? (
            <div
              role="menu"
              className="absolute right-0 top-12 z-[120] flex w-[min(calc(100vw-2rem),17.5rem)] flex-col gap-1 rounded-[18px] bg-bloomora-white p-2 shadow-[0_14px_34px_rgba(74,52,88,0.16)] ring-1 ring-[color:var(--bloomora-border)]"
            >
              <button
                type="button"
                role="menuitem"
                onClick={() => {
                  setOptionsOpen(false)
                  setEditingTitle(true)
                }}
                className="flex w-full items-center rounded-xl px-3 py-2.5 text-left text-sm font-semibold text-bloomora-deep transition hover:bg-bloomora-blush"
              >
                Editar nombre de la meta
              </button>
              <button
                type="button"
                role="menuitem"
                onClick={openMeasureConfig}
                className="flex w-full items-center rounded-xl px-3 py-2.5 text-left text-sm font-semibold text-bloomora-deep transition hover:bg-bloomora-blush"
              >
                Configurar meta diaria
              </button>
              <button
                type="button"
                role="menuitem"
                onClick={() => {
                  toggleTemplate(goal.id)
                  setOptionsOpen(false)
                }}
                className="flex w-full items-center rounded-xl px-3 py-2.5 text-left text-sm font-semibold text-bloomora-deep transition hover:bg-bloomora-blush"
              >
                {isTemplate(goal.id)
                  ? '✓ Enviado a las tareas de hoy'
                  : 'Enviar a las tareas de hoy'}
              </button>
              <button
                type="button"
                role="menuitem"
                onClick={() => {
                  setOptionsOpen(false)
                  setShareInitialKind(undefined)
                  setShareOpen(true)
                }}
                className="flex w-full items-center rounded-xl px-3 py-2.5 text-left text-sm font-semibold text-bloomora-deep transition hover:bg-bloomora-blush"
              >
                Compartir mi logro
              </button>
              {isBloomoraNativeApp() ? (
                <button
                  type="button"
                  role="menuitem"
                  onClick={() => {
                    setOptionsOpen(false)
                    setWidgetModalOpen(true)
                  }}
                  className="flex w-full items-center rounded-xl px-3 py-2.5 text-left text-sm font-semibold text-bloomora-deep transition hover:bg-bloomora-blush"
                >
                  Crear gadget en inicio
                </button>
              ) : null}
              {isBloomoraNativeApp() && canLinkHealthSteps(goal) ? (
                <button
                  type="button"
                  role="menuitem"
                  onClick={() => {
                    setOptionsOpen(false)
                    setHealthModalOpen(true)
                  }}
                  className="flex w-full items-center justify-between gap-2 rounded-xl px-3 py-2.5 text-left text-sm font-semibold text-bloomora-deep transition hover:bg-bloomora-blush"
                >
                  <span className="min-w-0">Pasos automáticos (Health Connect)</span>
                  {readHealthStepsLink()?.goalId === goal.id ? (
                    <span className="shrink-0 text-xs font-semibold text-bloomora-text-muted">
                      Activo
                    </span>
                  ) : null}
                </button>
              ) : null}
              <div className="my-1 border-t border-[color:var(--bloomora-border)]" />
              <div className="flex items-center justify-between gap-2 px-3 py-1.5">
                <span className="text-xs font-semibold text-bloomora-text-muted">
                  Color del tracker
                </span>
                <TrackerColorMenu
                  value={goal.trackerColorId}
                  accent={goal.accent}
                  onChange={(id) => {
                    setTrackerMut.mutate({ goalId: goal.id, trackerColorId: id })
                    setOptionsOpen(false)
                  }}
                />
              </div>
              <div className="my-1 border-t border-[color:var(--bloomora-border)]" />
              <button
                type="button"
                role="menuitem"
                disabled={deleteGoalMut.isPending}
                onClick={() => {
                  setOptionsOpen(false)
                  void handleDeleteGoal()
                }}
                className="flex w-full items-center rounded-xl px-3 py-2.5 text-left text-sm font-semibold text-[color:var(--bloomora-danger-fg)] transition hover:bg-[color:var(--bloomora-danger-soft)] disabled:opacity-50"
              >
                Eliminar meta
              </button>
            </div>
          ) : null}
        </div>
      </header>

      {editingTitle ? (
        <div className="bloomora-title-edit-strip flex flex-wrap items-end gap-2 rounded-[18px] bg-[color:var(--bloomora-surface-2)] p-3 ring-1 ring-[color:var(--bloomora-border)]">
          <label className="min-w-0 flex-1 text-xs font-semibold text-bloomora-text-muted">
            Nombre de la meta
            <input
              value={titleDraft}
              onChange={(e) => setTitleDraft(e.target.value)}
              className="mt-1 w-full rounded-xl border border-bloomora-line/50 px-3 py-2 text-sm font-semibold text-bloomora-deep"
              autoFocus
            />
          </label>
          <Button
            type="button"
            size="sm"
            onClick={saveTitle}
            disabled={updateFieldsMut.isPending}
          >
            Guardar
          </Button>
          <Button
            type="button"
            variant="ghost"
            size="sm"
            onClick={() => {
              setTitleDraft(goal.title)
              setEditingTitle(false)
            }}
          >
            Cancelar
          </Button>
        </div>
      ) : null}

      <GoalReminderEditor
        mode="card"
        value={{
          enabled: goal.reminder?.enabled ?? false,
          time:
            goal.reminder?.timeMin != null
              ? toTimeInputValue(goal.reminder.timeMin)
              : '07:30',
          days: goal.reminder?.days ?? [],
          sound: goal.reminder?.sound ?? 'amanecer',
        }}
        onSave={(next) => {
          setReminderFeedback(null)
          updateFieldsMut.mutate(
            {
              goalId: goal.id,
              patch: {
                reminder_enabled: next.enabled,
                reminder_time_min: next.enabled
                  ? minutesFromTimeInput(next.time)
                  : null,
                reminder_days:
                  next.enabled && next.days.length > 0 && next.days.length < 7
                    ? next.days
                    : null,
                reminder_sound: next.sound,
              },
            },
            {
              onSuccess: () => {
                setReminderFeedback({
                  kind: 'ok',
                  text: next.enabled
                    ? '✓ Recordatorio guardado y listo.'
                    : '✓ Recordatorio desactivado.',
                })
              },
              onError: () => {
                setReminderFeedback({
                  kind: 'err',
                  text: 'No se pudo guardar el recordatorio. Intenta de nuevo.',
                })
              },
            },
          )
        }}
      />

      {reminderFeedback ? (
        <div
          role="status"
          aria-live="polite"
          className={
            reminderFeedback.kind === 'ok'
              ? 'rounded-2xl border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] px-4 py-2.5 text-sm font-semibold text-bloomora-deep shadow-sm'
              : 'rounded-2xl border border-red-200 bg-red-50 px-4 py-2.5 text-sm font-semibold text-red-700'
          }
        >
          {reminderFeedback.text}
        </div>
      ) : null}

      {searchParams.get('nueva') === '1' &&
      !onboardingDismissed &&
      (goal.totalMarkedDays ?? 0) === 0 ? (
        <div
          role="status"
          className="flex flex-wrap items-center justify-between gap-3 rounded-[18px] bg-bloomora-lavender-50 px-4 py-3 ring-1 ring-bloomora-lilac/45"
        >
          <p className="min-w-0 flex-1 text-sm font-semibold text-bloomora-deep">
            Toca el círculo de hoy para marcar tu primer avance 🌱
          </p>
          <button
            type="button"
            onClick={dismissOnboarding}
            className="min-h-11 rounded-full bg-bloomora-white px-4 text-sm font-semibold text-bloomora-violet ring-1 ring-bloomora-lilac/45 transition hover:bg-bloomora-blush focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-bloomora-violet"
          >
            Entendido
          </button>
        </div>
      ) : null}

      <GoalTrackerPanel
        title={goal.title}
        accent={goal.accent}
        trackerColorId={goal.trackerColorId}
        allCompletedDaysByMonth={goal.completedDaysByMonth}
        goalStartDate={goal.fecha_inicio}
        streakDays={goal.streak}
        totalMarkedDays={goal.totalMarkedDays}
        {...(goal.frecuencia === 'mensual'
          ? {}
          : {
              progreso: goal.progreso,
              objetivo: goal.objetivo,
              bestStreak: goal.bestStreak,
            })}
        year={viewYear}
        monthIndex0={viewMonthIndex0}
        completedDays={completedDays}
        pendingDays={pendingByGoal.get(goal.id)}
        onToggleDay={handleToggleDay}
        measure={goal.measure}
        dayValues={goal.dayValues}
        categoria={goal.categoria}
        onEditDayValue={handleEditDayValue}
        monthNavigation={{
          onPrev: () => shiftMonth(-1),
          onNext: () => shiftMonth(1),
        }}
      />

      {measureConfigOpen
        ? createPortal(
            <>
              <button
                type="button"
                aria-label="Cerrar"
                className="fixed inset-0 border-0 bg-[color:var(--bloomora-overlay)] p-0"
                style={{ zIndex: 10080 }}
                onClick={() => setMeasureConfigOpen(false)}
              />
              <div
                role="dialog"
                aria-modal="true"
                aria-labelledby={measureConfigTitleId}
                className="fixed left-1/2 top-1/2 flex w-[min(calc(100%-1.5rem),22.5rem)] -translate-x-1/2 -translate-y-1/2 flex-col gap-3 rounded-[1.25rem] border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] p-[clamp(0.9rem,3.5vw,1.25rem)] shadow-[0_16px_40px_rgba(0,0,0,0.18)]"
                style={{ zIndex: 10085 }}
              >
                <h2
                  id={measureConfigTitleId}
                  className="text-base font-bold text-[color:var(--bloomora-text)]"
                >
                  Configurar meta diaria
                </h2>
                <div className="flex items-center justify-between gap-3">
                  <span className="text-sm font-semibold text-[color:var(--bloomora-text)]">
                    Cantidad objetivo
                  </span>
                  <button
                    type="button"
                    role="switch"
                    aria-checked={measureEnabled}
                    aria-label="Activar cantidad objetivo diaria"
                    onClick={() => {
                      setMeasureEnabled((prev) => {
                        const next = !prev
                        if (next && !measureTarget) {
                          const unit = measureUnit.trim()
                          const fallback = DEFAULT_DAILY_TARGET[unit]
                          if (fallback) setMeasureTarget(String(fallback))
                        }
                        return next
                      })
                    }}
                    className={cn(
                      'relative h-7 w-12 shrink-0 rounded-full transition',
                      measureEnabled
                        ? 'bg-[color:var(--bloomora-accent-bg)]'
                        : 'bg-[color:var(--bloomora-surface-3)] ring-1 ring-[color:var(--bloomora-border)]',
                    )}
                  >
                    <span
                      className={cn(
                        'absolute top-1 size-5 rounded-full bg-[color:var(--bloomora-surface-1)] shadow transition-[left]',
                        measureEnabled ? 'left-6' : 'left-1',
                      )}
                    />
                  </button>
                </div>
                {measureEnabled ? (
                  <>
                    <label className="text-xs font-semibold text-[color:var(--bloomora-text-muted)]">
                      Meta diaria
                      <input
                        value={measureTarget}
                        onChange={(e) => setMeasureTarget(e.target.value)}
                        inputMode="decimal"
                        className="mt-1 w-full rounded-xl border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-2)] px-3 py-2 text-sm font-semibold text-[color:var(--bloomora-text)] outline-none focus:ring-2 focus:ring-[color:var(--bloomora-accent)]"
                        placeholder="10000"
                      />
                    </label>
                    <label className="text-xs font-semibold text-[color:var(--bloomora-text-muted)]">
                      Unidad
                      <input
                        value={measureUnit}
                        onChange={(e) => setMeasureUnit(e.target.value)}
                        className="mt-1 w-full rounded-xl border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-2)] px-3 py-2 text-sm font-semibold text-[color:var(--bloomora-text)] outline-none focus:ring-2 focus:ring-[color:var(--bloomora-accent)]"
                        placeholder="pasos, km, min…"
                      />
                    </label>
                    <div
                      className="grid grid-cols-2 gap-1 rounded-full bg-[color:var(--bloomora-surface-3)] p-1"
                      role="group"
                      aria-label="Dirección de la meta"
                    >
                      {(
                        [
                          ['min', 'Mínimo'],
                          ['max', 'Máximo'],
                        ] as const
                      ).map(([value, label]) => (
                        <button
                          key={value}
                          type="button"
                          aria-pressed={measureDirection === value}
                          onClick={() => setMeasureDirection(value)}
                          className={cn(
                            'min-h-10 rounded-full px-3 text-sm font-bold transition',
                            measureDirection === value
                              ? 'bg-[color:var(--bloomora-accent-bg)] text-[color:var(--bloomora-accent-on)]'
                              : 'text-[color:var(--bloomora-text-muted)]',
                          )}
                        >
                          {label}
                        </button>
                      ))}
                    </div>
                  </>
                ) : (
                  <p className="text-xs font-semibold text-[color:var(--bloomora-text-muted)]">
                    Sin cantidad: el día se marca como cumplí / no cumplí.
                  </p>
                )}
                <div className="mt-1 grid grid-cols-2 gap-2">
                  <Button
                    type="button"
                    variant="secondary"
                    onClick={() => setMeasureConfigOpen(false)}
                  >
                    Cancelar
                  </Button>
                  <Button
                    type="button"
                    onClick={saveMeasureConfig}
                    disabled={
                      updateFieldsMut.isPending ||
                      (measureEnabled &&
                        (!measureUnit.trim() || parseDailyTarget(measureTarget) == null))
                    }
                  >
                    Guardar
                  </Button>
                </div>
              </div>
            </>,
            document.body,
          )
        : null}

      {widgetModalOpen ? <GoalWidgetModal goal={goal} onClose={closeWidgetModal} /> : null}

      {healthModalOpen ? (
        <GoalHealthStepsModal goal={goal} cedula={cedula} onClose={closeHealthModal} />
      ) : null}

      {celebrateStats && celebrateKind ? (
        <ShareAchievementCelebrate
          open
          firstName={firstName}
          stats={celebrateStats}
          onDismiss={() => setCelebrateKind(null)}
          onShare={() => {
            setShareInitialKind(celebrateKind)
            setCelebrateKind(null)
            setShareOpen(true)
          }}
        />
      ) : null}

      <ShareAchievementModal
        open={shareOpen}
        goal={goal}
        year={viewYear}
        monthIndex0={viewMonthIndex0}
        initialKind={shareInitialKind}
        firstName={firstName}
        onClose={() => setShareOpen(false)}
      />
    </div>
  )
}
