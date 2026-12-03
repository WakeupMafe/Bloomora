import { useCallback, useEffect, useMemo, useState } from 'react'
import { useParams, useSearchParams } from 'react-router-dom'
import { BackButton } from '@/components/navigation/BackButton'
import { Button } from '@/components/ui/Button'
import { GoalTrackerPanel } from '@/features/goals/GoalTrackerPanel'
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
import {
  useBloomoraGoals,
  usePendingGoalDays,
  useSetGoalDayMutation,
  useUpdateGoalFieldsMutation,
  useUpdateGoalTrackerColorMutation,
} from '@/hooks/useBloomoraGoals'
import {
  mockProfileFirstName,
} from '@/data/dashboardMock'
import { profileFirstName } from '@/lib/profileAvatarSrc'

const GOAL_ONBOARDING_KEY = 'bloomora-goal-onboarding-v1'

export function GoalTrackerPage() {
  const { goalId } = useParams<{ goalId: string }>()
  const { cedula, phone } = useUserPhone()
  const { data: profile } = useBloomoraProfile(phone)
  const firstName = profileFirstName(profile ?? undefined, mockProfileFirstName)
  const { isTemplate, toggleTemplate } = useGoalTaskTemplates(cedula)
  const { data: goals = [], isLoading } = useBloomoraGoals(cedula)
  const setGoalDay = useSetGoalDayMutation(cedula)
  const pendingByGoal = usePendingGoalDays(cedula)
  const setTrackerMut = useUpdateGoalTrackerColorMutation(cedula)
  const updateFieldsMut = useUpdateGoalFieldsMutation(cedula)

  const goal = goals.find((g) => g.id === goalId)
  const [searchParams, setSearchParams] = useSearchParams()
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

  useEffect(() => {
    if (goal) setTitleDraft(goal.title)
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

  const handleToggleDay = (day: number, done: boolean) => {
    if (!goal) return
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
      <header className="flex items-center gap-3">
        <BackButton parentTo="/app/goals/overview" parentLabel="Metas" />
        <div className="min-w-0">
          <h1 className="min-w-0 truncate text-lg font-bold text-bloomora-deep sm:text-xl">
            {goal.title}
          </h1>
          {goal.description?.trim() ? (
            <p className="mt-1 text-xs italic text-bloomora-violet/85">
              “{goal.description.trim()}”
            </p>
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
      ) : (
        <div className="flex flex-wrap items-center gap-2">
          <button
            type="button"
            onClick={() => setEditingTitle(true)}
            className="w-fit text-left text-xs font-semibold text-bloomora-violet underline-offset-2 hover:underline"
          >
            Editar nombre de la meta
          </button>
          <button
            type="button"
            onClick={() => toggleTemplate(goal.id)}
            className={`rounded-full px-3 py-1 text-xs font-semibold ring-1 transition ${
              isTemplate(goal.id)
                ? 'bg-bloomora-lavender-50 text-bloomora-deep ring-bloomora-lilac/45'
                : 'bg-[color:var(--bloomora-surface-2)] text-[color:var(--bloomora-accent)] ring-[color:var(--bloomora-border)] hover:bg-[color:var(--bloomora-surface-3)]'
            }`}
          >
            {isTemplate(goal.id)
              ? '✅ Guardado como formato de tarea'
              : '¿Guardar como formato de tarea?'}
          </button>
          <Button
            type="button"
            variant="secondary"
            size="sm"
            className="rounded-full"
            onClick={() => {
              setShareInitialKind(undefined)
              setShareOpen(true)
            }}
          >
            Compartir mi logro
          </Button>
        </div>
      )}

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
        onTrackerColorChange={(id) =>
          setTrackerMut.mutate({ goalId: goal.id, trackerColorId: id })
        }
        year={viewYear}
        monthIndex0={viewMonthIndex0}
        completedDays={completedDays}
        pendingDays={pendingByGoal.get(goal.id)}
        onToggleDay={handleToggleDay}
        monthNavigation={{
          onPrev: () => shiftMonth(-1),
          onNext: () => shiftMonth(1),
        }}
      />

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
