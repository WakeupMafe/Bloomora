import { memo, useEffect, useMemo, useState, type CSSProperties } from 'react'
import type { MockGoalRow } from '@/data/dashboardMock'
import { useIsAdmin } from '@/hooks/useAdmin'
import { cn } from '@/utils/cn'
import { MonthNavPill } from '@/features/goals/MonthNavPill'
import {
  CHECK_MEASURE,
  formatCompactMeasure,
  formatMeasureNumber,
  goalDateKey,
  markCompliance,
  MACRO_SHORT,
  activeMacroKeys,
  type GoalMarkValue,
  type GoalMeasure,
} from '@/features/goals/goalMeasure'
import {
  daysInMonth,
  monthWeekRows,
} from '@/features/goals/goalTrackerUtils'
import {
  getTrackerSwatch,
  type TrackerSwatch,
} from '@/features/goals/trackerColorPalette'

const WD_LABELS = ['LUN', 'MAR', 'MIÉ', 'JUE', 'VIE', 'SÁB', 'DOM'] as const

export type GoalComplianceGridProps = {
  year: number
  monthIndex0: number
  accent: MockGoalRow['accent']
  trackerColorId?: string
  measure?: GoalMeasure
  dayValues?: Record<string, GoalMarkValue>
  completedDays: number[]
  pendingDays?: readonly number[]
  onEditDayValue?: (dateKey: string) => void
  readOnly?: boolean
  monthNavigation?: {
    onPrev: () => void
    onNext: () => void
  }
  minAllowedDate?: string | null
}

function ymdNum(year: number, monthIndex0: number, day: number) {
  return year * 10000 + (monthIndex0 + 1) * 100 + day
}

function parseMinNum(minAllowedDate: string | null | undefined): number | null {
  if (!minAllowedDate) return null
  const match = /^(\d{4})-(\d{2})-(\d{2})/.exec(minAllowedDate)
  if (!match) return null
  return ymdNum(Number(match[1]), Number(match[2]) - 1, Number(match[3]))
}

/** El `boxShadow` inline pisa las clases ring/shadow: incluye aquí «hoy» y «seleccionado». */
function metCellStyle(
  swatch: TrackerSwatch,
  state: { selected: boolean; today: boolean },
): CSSProperties {
  const shadows = [
    `inset 0 0 0 1px color-mix(in srgb, ${swatch.to} 55%, var(--bloomora-border))`,
  ]
  if (state.selected) shadows.push('0 0 0 2px var(--bloomora-accent)')
  if (state.today) {
    shadows.push(
      '0 0 0 2px var(--bloomora-cal-surface)',
      '0 0 0 3px var(--bloomora-day-today)',
    )
  }
  return {
    background: `color-mix(in srgb, ${swatch.to} 42%, var(--bloomora-surface-2))`,
    color: 'var(--bloomora-text)',
    boxShadow: shadows.join(', '),
  }
}

function compactDayValue(measure: GoalMeasure, value: GoalMarkValue | null): string | null {
  if (!value) return null
  if (measure.kind === 'amount') {
    if (value.amount == null) return null
    return formatCompactMeasure(value.amount)
  }
  if (measure.kind === 'macros') {
    const keys = activeMacroKeys(measure.macroTargets)
    if (keys.length === 0 || !value.macroAmounts) return null
    const first = keys[0]!
    const got = value.macroAmounts[first] ?? 0
    return `${MACRO_SHORT[first]}${formatCompactMeasure(got)}`
  }
  return null
}

function detailValueLine(
  measure: GoalMeasure,
  value: GoalMarkValue | null,
  marked: boolean,
): string {
  if (!value) {
    return marked ? 'Cumplido' : 'Sin registro'
  }
  if (measure.kind === 'amount') {
    const unit = measure.unit ?? ''
    const amount = formatMeasureNumber(value.amount ?? 0)
    const target = formatMeasureNumber(measure.dailyTarget ?? 0)
    return `${amount} / ${target} ${unit}`.replace(/\s+/g, ' ').trim()
  }
  if (measure.kind === 'macros') {
    return activeMacroKeys(measure.macroTargets)
      .map((key) => {
        const got = formatMeasureNumber(value.macroAmounts?.[key] ?? 0)
        const target = formatMeasureNumber(measure.macroTargets?.[key] ?? 0)
        return `${MACRO_SHORT[key]} ${got}/${target} g`
      })
      .join(' · ')
  }
  return marked ? 'Cumplido' : 'Sin registro'
}

function EditGlyph({ className }: { className?: string }) {
  return (
    <svg
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth="1.8"
      strokeLinecap="round"
      strokeLinejoin="round"
      className={className}
      aria-hidden
    >
      <path d="M12 20h9" />
      <path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4Z" />
    </svg>
  )
}

export const GoalComplianceGrid = memo(function GoalComplianceGrid({
  year,
  monthIndex0,
  accent,
  trackerColorId,
  measure: measureProp,
  dayValues,
  completedDays,
  pendingDays,
  onEditDayValue,
  readOnly,
  monthNavigation,
  minAllowedDate,
}: GoalComplianceGridProps) {
  const measure = measureProp ?? CHECK_MEASURE
  const { data: isAdmin } = useIsAdmin()
  const unrestricted = isAdmin === true
  const dim = daysInMonth(year, monthIndex0)
  const done = useMemo(
    () => new Set(completedDays.filter((d) => d >= 1 && d <= dim)),
    [completedDays, dim],
  )
  const pending = useMemo(() => new Set(pendingDays ?? []), [pendingDays])
  const rows = monthWeekRows(year, monthIndex0)
  const swatch = getTrackerSwatch(trackerColorId, accent)
  const today = new Date()
  const todayNum = ymdNum(today.getFullYear(), today.getMonth(), today.getDate())
  const yesterdayDate = new Date(today.getFullYear(), today.getMonth(), today.getDate() - 1)
  const yesterdayNum = ymdNum(
    yesterdayDate.getFullYear(),
    yesterdayDate.getMonth(),
    yesterdayDate.getDate(),
  )
  const minNum = useMemo(() => parseMinNum(minAllowedDate), [minAllowedDate])
  const sameMonth =
    today.getFullYear() === year && today.getMonth() === monthIndex0
  const defaultDay = sameMonth ? Math.min(today.getDate(), dim) : 1
  const [selectedDay, setSelectedDay] = useState(defaultDay)

  useEffect(() => {
    setSelectedDay(defaultDay)
  }, [defaultDay, year, monthIndex0])

  const elapsedLast = sameMonth
    ? Math.min(today.getDate(), dim)
    : ymdNum(year, monthIndex0, dim) < todayNum
      ? dim
      : 0

  const summary = useMemo(() => {
    let percentSum = 0
    let counted = 0
    let metDays = 0
    let total = 0
    for (let day = 1; day <= dim; day++) {
      const dateKey = goalDateKey(year, monthIndex0, day)
      const value = dayValues?.[dateKey] ?? null
      const marked = done.has(day)
      const compliance = markCompliance(measure, value)
      const inElapsed = day <= elapsedLast
      if (compliance.hasValue) {
        total +=
          measure.kind === 'amount'
            ? (value?.amount ?? 0)
            : activeMacroKeys(measure.macroTargets).reduce(
                (acc, key) => acc + (value?.macroAmounts?.[key] ?? 0),
                0,
              )
        if (inElapsed) {
          percentSum += compliance.percent
          counted += 1
        }
        if (measure.direction === 'max' ? compliance.met : compliance.percent >= 100) {
          metDays += 1
        }
      } else if (marked) {
        if (inElapsed) {
          percentSum += 100
          counted += 1
        }
        if (measure.direction !== 'max') metDays += 1
      } else if (inElapsed) {
        counted += 1
      }
    }
    const avg = counted > 0 ? percentSum / counted : 0
    const monthTarget =
      measure.kind === 'amount'
        ? (measure.dailyTarget ?? 0) * dim
        : activeMacroKeys(measure.macroTargets).reduce(
            (acc, key) => acc + (measure.macroTargets?.[key] ?? 0) * dim,
            0,
          )
    return { avg, metDays, total, monthTarget }
  }, [dayValues, dim, done, elapsedLast, measure, monthIndex0, year])

  const selectedKey = goalDateKey(year, monthIndex0, selectedDay)
  const selectedValue = dayValues?.[selectedKey] ?? null
  const selectedMarked = done.has(selectedDay)
  const selectedCompliance = markCompliance(measure, selectedValue)
  const selectedNum = ymdNum(year, monthIndex0, selectedDay)
  const selectedMarkable = selectedNum === todayNum || selectedNum === yesterdayNum
  const selectedBeforeStart = minNum != null && selectedNum < minNum
  const selectedEditable =
    !readOnly &&
    !!onEditDayValue &&
    (unrestricted || (selectedMarkable && !selectedBeforeStart && selectedNum <= todayNum))

  const unit = measure.unit ?? (measure.kind === 'macros' ? 'g' : '')
  const avgLabel = `${Math.round(summary.avg)}%`
  const totalLabel =
    measure.kind === 'macros'
      ? `${formatMeasureNumber(summary.total)} / ${formatMeasureNumber(summary.monthTarget)} g`
      : `${formatMeasureNumber(summary.total)} / ${formatMeasureNumber(summary.monthTarget)} ${unit}`.trim()

  const selectedPercentLabel = selectedValue
    ? `${Math.round(selectedCompliance.percent)}% de cumplimiento`
    : selectedMarked
      ? 'Cumplido'
      : 'Sin registro'
  const selectedExceeded = selectedCompliance.exceeded

  const openEdit = (day: number) => {
    const dateKey = goalDateKey(year, monthIndex0, day)
    onEditDayValue?.(dateKey)
  }

  return (
    <div className="bloomora-goal-compliance-grid w-full pt-1">
      {monthNavigation ? (
        <div className="mb-[clamp(0.65rem,2.4vw,1rem)]">
          <MonthNavPill
            year={year}
            monthIndex0={monthIndex0}
            onPrev={monthNavigation.onPrev}
            onNext={monthNavigation.onNext}
          />
        </div>
      ) : null}

      <div className="mb-[clamp(0.65rem,2.4vw,1rem)] grid grid-cols-3 gap-[clamp(0.35rem,1.6vw,0.65rem)]">
        {[
          { label: 'Promedio', value: avgLabel },
          { label: 'Días ≥ 100%', value: String(summary.metDays) },
          { label: 'Total del mes', value: totalLabel },
        ].map((card) => (
          <div
            key={card.label}
            className="min-w-0 rounded-[clamp(0.7rem,2.4vw,1rem)] bg-[color:var(--bloomora-surface-2)] px-[clamp(0.4rem,1.8vw,0.75rem)] py-[clamp(0.45rem,1.8vw,0.7rem)] ring-1 ring-[color:var(--bloomora-border)]"
          >
            <p className="truncate text-[clamp(0.58rem,2.2vw,0.7rem)] font-semibold text-[color:var(--bloomora-text-muted)]">
              {card.label}
            </p>
            <p className="mt-0.5 break-words text-[clamp(0.72rem,2.8vw,0.95rem)] font-bold leading-tight tabular-nums text-[color:var(--bloomora-text)]">
              {card.value}
            </p>
          </div>
        ))}
      </div>

      <div className="grid grid-cols-7 gap-[clamp(0.2rem,1.1vw,0.45rem)]">
        {WD_LABELS.map((label) => (
          <div
            key={label}
            className="flex min-h-[clamp(1.15rem,4vw,1.6rem)] items-center justify-center text-[clamp(0.55rem,2vw,0.68rem)] font-bold uppercase tracking-wide text-[color:var(--bloomora-text-muted)]"
          >
            {label}
          </div>
        ))}

        {rows.map((week, wi) =>
          week.map((day, di) => {
            const key = day === null ? `e-${wi}-${di}` : `d-${day}`
            if (day === null) {
              return (
                <div
                  key={key}
                  className="pointer-events-none min-h-[clamp(3.15rem,12vw,4.35rem)]"
                  aria-hidden
                />
              )
            }

            const dateKey = goalDateKey(year, monthIndex0, day)
            const value = dayValues?.[dateKey] ?? null
            const marked = done.has(day)
            const compliance = markCompliance(measure, value)
            const cellNum = ymdNum(year, monthIndex0, day)
            const isTodayCell = cellNum === todayNum
            const future = cellNum > todayNum
            const markable = cellNum === todayNum || cellNum === yesterdayNum
            const beforeGoalStart = minNum != null && cellNum < minNum
            const inFlight = pending.has(day)
            const editable =
              !readOnly &&
              !!onEditDayValue &&
              (unrestricted || (markable && !beforeGoalStart)) &&
              !inFlight
            const highlightMet =
              (compliance.hasValue &&
                (measure.direction === 'max'
                  ? compliance.met
                  : compliance.percent >= 100)) ||
              (marked && !compliance.hasValue && measure.direction !== 'max')
            const exceeded = compliance.exceeded
            const compact = compactDayValue(measure, value)
            const percentText = compliance.hasValue
              ? `${Math.round(compliance.percent)}%`
              : '—'
            const selected = selectedDay === day

            return (
              <button
                key={key}
                type="button"
                disabled={inFlight}
                aria-busy={inFlight || undefined}
                data-met={highlightMet ? 'true' : 'false'}
                data-exceeded={exceeded ? 'true' : 'false'}
                data-today={isTodayCell ? 'true' : 'false'}
                data-selected={selected ? 'true' : 'false'}
                onClick={() => {
                  setSelectedDay(day)
                  if (editable) openEdit(day)
                }}
                style={
                  highlightMet && !exceeded
                    ? metCellStyle(swatch, { selected, today: isTodayCell })
                    : undefined
                }
                className={cn(
                  'flex min-h-[clamp(3.15rem,12vw,4.35rem)] min-w-0 flex-col items-center justify-center gap-[clamp(0.05rem,0.4vw,0.15rem)] rounded-[clamp(0.45rem,1.8vw,0.75rem)] px-[clamp(0.1rem,0.6vw,0.25rem)] py-[clamp(0.2rem,0.8vw,0.35rem)] text-center transition',
                  'focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[color:var(--bloomora-focus)]',
                  inFlight && 'animate-pulse cursor-wait',
                  !highlightMet &&
                    !exceeded &&
                    'bg-[color:var(--bloomora-day-bg)] text-[color:var(--bloomora-day-fg)] shadow-[inset_0_0_0_1px_var(--bloomora-day-border)]',
                  exceeded &&
                    'bg-[color:var(--bloomora-danger-soft)] text-[color:var(--bloomora-danger-fg)] shadow-[inset_0_0_0_1px_var(--bloomora-danger)]',
                  (future || beforeGoalStart) &&
                    !marked &&
                    !compliance.hasValue &&
                    'bg-transparent text-[color:var(--bloomora-day-locked-fg)] shadow-none ring-1 ring-dashed ring-[color:var(--bloomora-border)]',
                  isTodayCell &&
                    'shadow-[0_0_0_2px_var(--bloomora-cal-surface),0_0_0_3px_var(--bloomora-day-today)]',
                  selected && 'ring-2 ring-[color:var(--bloomora-accent)]',
                  editable && 'cursor-pointer active:scale-[0.98]',
                  readOnly && 'cursor-default',
                )}
                aria-label={
                  compliance.hasValue
                    ? `Día ${day}, ${Math.round(compliance.percent)} por ciento`
                    : marked
                      ? `Día ${day}, cumplido`
                      : `Día ${day}`
                }
              >
                <span className="text-[clamp(0.58rem,2.1vw,0.72rem)] font-bold tabular-nums leading-none">
                  {day}
                </span>
                <span className="text-[clamp(0.62rem,2.4vw,0.8rem)] font-extrabold tabular-nums leading-none">
                  {compliance.hasValue ? (
                    percentText
                  ) : marked ? (
                    <svg
                      viewBox="0 0 24 24"
                      fill="none"
                      stroke="currentColor"
                      strokeWidth="2.2"
                      strokeLinecap="round"
                      strokeLinejoin="round"
                      className="mx-auto size-[clamp(0.7rem,2.6vw,0.9rem)]"
                      aria-hidden
                    >
                      <path d="M20 6 9 17l-5-5" />
                    </svg>
                  ) : (
                    percentText
                  )}
                </span>
                <span className="max-w-full truncate text-[clamp(0.5rem,1.9vw,0.65rem)] font-semibold tabular-nums leading-none opacity-80">
                  {compact ?? ''}
                </span>
              </button>
            )
          }),
        )}
      </div>

      <div className="mt-[clamp(0.65rem,2.4vw,1rem)] flex flex-wrap items-center justify-between gap-2 rounded-full bg-[color:var(--bloomora-surface-3)] px-[clamp(0.7rem,2.6vw,1rem)] py-[clamp(0.4rem,1.6vw,0.6rem)] ring-1 ring-[color:var(--bloomora-border)]">
        <p className="min-w-0 flex-1 text-[clamp(0.68rem,2.5vw,0.82rem)] font-semibold text-[color:var(--bloomora-text)]">
          Día {selectedDay} · {selectedPercentLabel}
          {selectedExceeded ? ' · excedido' : ''}
          {selectedValue
            ? ` · ${detailValueLine(measure, selectedValue, selectedMarked)}`
            : ''}
        </p>
        {selectedEditable ? (
          <button
            type="button"
            onClick={() => openEdit(selectedDay)}
            className="inline-flex min-h-[clamp(2rem,7vw,2.4rem)] shrink-0 items-center gap-1.5 rounded-full bg-[color:var(--bloomora-surface-2)] px-[clamp(0.6rem,2.2vw,0.85rem)] text-[clamp(0.68rem,2.4vw,0.8rem)] font-bold text-[color:var(--bloomora-accent)] ring-1 ring-[color:var(--bloomora-border)]"
          >
            <EditGlyph className="size-[clamp(0.85rem,3vw,1.05rem)]" />
            Editar
          </button>
        ) : null}
      </div>
    </div>
  )
})
