import { useState } from 'react'
import { MascotAvatar } from '@/components/brand/MascotAvatar'
import {
  GoalIcon,
  GoalMilestoneIcon,
  inferGoalIconId,
  stripLeadingEmoji,
} from '@/components/goals/GoalIconPack'
import type { MockGoalRow } from '@/data/dashboardMock'
import { cn } from '@/utils/cn'
import { GoalComplianceGrid } from '@/features/goals/GoalComplianceGrid'
import { GoalTrackerGrid } from '@/features/goals/GoalTrackerGrid'
import {
  needsMeasure,
  type GoalCategoria,
  type GoalMarkValue,
  type GoalMeasure,
} from '@/features/goals/goalMeasure'
import {
  buildGoalProgressInsights,
  computeStreak,
  daysInMonth,
  moodCaption,
  trackerMood,
} from '@/features/goals/goalTrackerUtils'
import { TrackerColorMenu } from '@/features/goals/TrackerColorMenu'

export type GoalTrackerPanelProps = {
  title: string
  accent: MockGoalRow['accent']
  trackerColorId?: string
  onTrackerColorChange?: (trackerColorId: string) => void
  year: number
  monthIndex0: number
  completedDays: number[]
  pendingDays?: readonly number[]
  onToggleDay?: (day: number, done: boolean) => void
  readOnly?: boolean
  monthNavigation?: {
    onPrev: () => void
    onNext: () => void
  }
  allCompletedDaysByMonth?: Record<string, number[]>
  goalStartDate?: string | null
  /** Racha y total de toda la historia (agregados). Si faltan, se calculan con los días cargados. */
  streakDays?: number
  totalMarkedDays?: number
  progreso?: number
  objetivo?: number
  bestStreak?: number
  measure?: GoalMeasure
  dayValues?: Record<string, GoalMarkValue>
  categoria?: GoalCategoria
  onEditDayValue?: (dateKey: string) => void
}

export function GoalTrackerPanel({
  title,
  accent,
  trackerColorId,
  onTrackerColorChange,
  year,
  monthIndex0,
  completedDays,
  pendingDays,
  onToggleDay,
  readOnly,
  monthNavigation,
  allCompletedDaysByMonth,
  goalStartDate,
  streakDays,
  totalMarkedDays,
  measure,
  dayValues,
  onEditDayValue,
}: GoalTrackerPanelProps) {
  const dim = daysInMonth(year, monthIndex0)
  const showMeasureViews = needsMeasure({ measure })
  const [panelView, setPanelView] = useState<'racha' | 'cumplimiento'>('racha')
  const done = completedDays.filter((d) => d >= 1 && d <= dim)
  const count = done.length
  const ratio = dim > 0 ? count / dim : 0
  const monthStreak = computeStreak(year, monthIndex0, completedDays)
  const progress = buildGoalProgressInsights(allCompletedDaysByMonth)
  const streak = Math.max(monthStreak, progress.diasConsecutivos, streakDays ?? 0)
  const totalShown = Math.max(progress.totalDiasCumplidos, totalMarkedDays ?? 0)
  const mood = trackerMood(count, dim, streak)
  const vivid = ratio >= 0.2
  const cleanTitle = stripLeadingEmoji(title)
  const iconId = inferGoalIconId(title, accent)
  const streakSubtitle = progress.streakBadge ? progress.streakBadge.label : null
  const rawEncouragement =
    progress.comebackMessage ?? progress.milestoneMessage ?? progress.dynamicMessage
  const encouragement = rawEncouragement
    .replace(/[\p{Extended_Pictographic}\uFE0F]/gu, '')
    .replace(/\s{2,}/g, ' ')
    .trim()
  const celebrating = mood === 'celebrate' || streak >= 3

  return (
    <article
      className={cn(
        'bloomora-goal-tracker-panel relative overflow-visible rounded-[clamp(1.375rem,3vw,1.625rem)] p-[clamp(1.125rem,3.5vw,1.75rem)] shadow-[0_8px_28px_rgba(91,74,140,0.08)] ring-1 ring-[color:var(--bloomora-border)]',
        'bg-[linear-gradient(168deg,#FFF9FC_0%,#FDECF5_32%,#f5ecfc_58%,#D6F0FF_100%)]',
      )}
    >
      <header className="relative z-[1] flex flex-wrap items-center justify-between gap-3">
        <div className="flex min-w-0 items-center gap-3.5">
          <div className="grid size-11 shrink-0 place-items-center rounded-2xl bg-[color:var(--bloomora-surface-2)] text-[color:var(--bloomora-accent)] ring-1 ring-[color:var(--bloomora-border)]">
            <GoalIcon id={iconId} className="size-5" />
          </div>
          <div className="min-w-0">
            <h1 className="text-[clamp(1.2rem,3vw,1.75rem)] font-bold leading-tight tracking-tight text-bloomora-deep">
              {cleanTitle}
            </h1>
            <p className="mt-0.5 text-xs font-medium text-bloomora-text-muted sm:text-sm">
              Marca los días en los que avanzaste
            </p>
          </div>
        </div>
        {!readOnly && onTrackerColorChange ? (
          <TrackerColorMenu
            value={trackerColorId}
            accent={accent}
            onChange={onTrackerColorChange}
          />
        ) : null}
      </header>

      <div
        key={`${year}-${monthIndex0}`}
        className={cn(
          'relative z-[1] mt-5 space-y-4',
          monthNavigation && 'bloomora-tracker-month-animate',
        )}
      >
        <div>
          <div className="mb-2 flex flex-wrap items-center justify-between gap-2 text-sm">
            <span className="font-bold tabular-nums text-bloomora-deep">
              {count} / {dim} días cumplidos
            </span>
            <div className="flex flex-wrap items-center justify-end gap-2">
              {showMeasureViews ? (
                <div
                  role="tablist"
                  aria-label="Vista del tracker"
                  className="inline-flex rounded-full bg-[color:var(--bloomora-surface-3)] p-0.5 ring-1 ring-[color:var(--bloomora-border)]"
                >
                  {(
                    [
                      ['racha', 'Racha'],
                      ['cumplimiento', 'Cumplimiento'],
                    ] as const
                  ).map(([id, label]) => (
                    <button
                      key={id}
                      type="button"
                      role="tab"
                      aria-selected={panelView === id}
                      onClick={() => setPanelView(id)}
                      className={cn(
                        'min-h-8 rounded-full px-2.5 text-xs font-bold transition',
                        panelView === id
                          ? 'bg-[color:var(--bloomora-accent-bg)] text-[color:var(--bloomora-accent-on)]'
                          : 'text-[color:var(--bloomora-text-muted)]',
                      )}
                    >
                      {label}
                    </button>
                  ))}
                </div>
              ) : null}
              {streak > 0 ? (
                <span
                  data-vivid={vivid ? 'true' : 'false'}
                  className="bloomora-tracker-streak-pill inline-flex items-center gap-1 rounded-full bg-[color:var(--bloomora-surface-2)] px-2.5 py-0.5 text-xs font-semibold text-bloomora-deep ring-1 ring-[color:var(--bloomora-border)]"
                >
                  {streak} {streak === 1 ? 'día seguido' : 'días seguidos'}
                  {streakSubtitle ? ` · ${streakSubtitle}` : ''}
                </span>
              ) : null}
            </div>
          </div>
          <div
            className={cn(
              'bloomora-tracker-progress-track h-2.5 overflow-hidden rounded-full bg-[color:var(--bloomora-surface-2)] shadow-inner',
              vivid && 'ring-1 ring-white/80',
            )}
          >
            <div
              className={cn(
                'h-full rounded-full transition-[width,filter] duration-500 ease-out',
                vivid
                  ? 'bg-gradient-to-r from-bloomora-rose via-bloomora-lilac to-bloomora-sky-deep shadow-[0_0_12px_rgba(184,168,232,0.45)]'
                  : 'bg-gradient-to-r from-bloomora-lavender-100 to-bloomora-rose/70',
              )}
              style={{ width: `${Math.min(100, (count / dim) * 100)}%` }}
            />
          </div>
        </div>

        <div className="bloomora-goal-tracker-calendar-surface rounded-[18px] sm:rounded-[20px]">
          {showMeasureViews && panelView === 'cumplimiento' ? (
            <GoalComplianceGrid
              year={year}
              monthIndex0={monthIndex0}
              accent={accent}
              trackerColorId={trackerColorId}
              measure={measure}
              dayValues={dayValues}
              completedDays={completedDays}
              pendingDays={pendingDays}
              onEditDayValue={onEditDayValue}
              readOnly={readOnly}
              monthNavigation={monthNavigation}
              minAllowedDate={goalStartDate}
            />
          ) : (
            <GoalTrackerGrid
              variant="plain"
              year={year}
              monthIndex0={monthIndex0}
              accent={accent}
              trackerColorId={trackerColorId}
              completedDays={completedDays}
              pendingDays={pendingDays}
              onToggleDay={onToggleDay}
              readOnly={readOnly}
              monthNavigation={monthNavigation}
              minAllowedDate={goalStartDate}
            />
          )}
        </div>
        <div className="mt-2 flex flex-wrap items-end justify-between gap-3 border-t border-[color:var(--bloomora-border)] pt-3">
          <div className="min-w-[11rem] flex-1 space-y-1.5">
            <div className="inline-flex w-fit items-center gap-1.5 whitespace-nowrap rounded-full bg-[color:var(--bloomora-surface-2)] px-3 py-1 text-xs font-semibold text-bloomora-deep ring-1 ring-[color:var(--bloomora-border)]">
              <GoalMilestoneIcon />
              <span>{encouragement}</span>
            </div>
            <p className="text-xs tabular-nums text-bloomora-text-muted">
              Total: {totalShown} días
              {progress.ultimoDiaMarcado ? ` · Último: ${progress.ultimoDiaMarcado}` : ''}
            </p>
          </div>

          <div
            className="pointer-events-none ml-auto flex shrink-0 items-end gap-2"
            aria-hidden
          >
            <div className="bloomora-tracker-mood-pill mb-1 rounded-full bg-[color:var(--bloomora-surface-2)] px-3 py-1 text-xs font-semibold text-bloomora-deep ring-1 ring-[color:var(--bloomora-border)]">
              {moodCaption(mood)}
            </div>
            <MascotAvatar
              className={cn(
                'w-[clamp(3.25rem,12vw,4.25rem)] drop-shadow-[0_6px_14px_rgba(15,23,42,0.14)] transition-transform duration-300',
                mood === 'neutral' && 'opacity-90',
                celebrating && 'scale-105 motion-safe:animate-bounce',
              )}
            />
          </div>
        </div>
      </div>
    </article>
  )
}
