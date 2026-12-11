import { memo, useMemo } from 'react'
import type { MockGoalRow } from '@/data/dashboardMock'
import { useIsAdmin } from '@/hooks/useAdmin'
import { cn } from '@/utils/cn'
import { MonthNavPill } from '@/features/goals/MonthNavPill'
import {
  daysInMonth,
  monthLabelEs,
  monthWeekRows,
} from '@/features/goals/goalTrackerUtils'
import {
  getCompletedCellStyle,
  getTrackerSwatch,
} from '@/features/goals/trackerColorPalette'

const WD_LABELS = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'] as const

type GoalTrackerGridProps = {
  year: number
  monthIndex0: number
  accent: MockGoalRow['accent']
  /** Paleta para días completados; si falta, se infiere del acento. */
  trackerColorId?: string
  completedDays: number[]
  /** Días cuya escritura sigue en vuelo: solo esa celda se bloquea. */
  pendingDays?: readonly number[]
  /** `done` es el estado deseado (no un toggle ciego). */
  onToggleDay?: (day: number, done: boolean) => void
  readOnly?: boolean
  /** Vista resumen: celdas más pequeñas */
  compact?: boolean
  /** Título del mes sobre la cuadrícula */
  showMonthBanner?: boolean
  /** Flechas ‹ › para cambiar de mes (p. ej. tracker individual). */
  monthNavigation?: {
    onPrev: () => void
    onNext: () => void
  }
  /** No permite marcar días anteriores a esta fecha (YYYY-MM-DD). */
  minAllowedDate?: string | null
  /**
   * `card`: tarjeta con fondo y sombra (p. ej. vista general).
   * `plain`: solo la cuadrícula, para incrustar dentro de `GoalTrackerPanel`.
   */
  variant?: 'card' | 'plain'
}

function ymdNum(year: number, monthIndex0: number, day: number) {
  return year * 10000 + (monthIndex0 + 1) * 100 + day
}

export const GoalTrackerGrid = memo(function GoalTrackerGrid({
  year,
  monthIndex0,
  accent,
  trackerColorId,
  completedDays,
  pendingDays,
  onToggleDay,
  readOnly,
  compact = false,
  showMonthBanner = true,
  monthNavigation,
  variant = 'card',
  minAllowedDate,
}: GoalTrackerGridProps) {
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
  const minNum = useMemo(() => {
    if (!minAllowedDate) return null
    const match = /^(\d{4})-(\d{2})-(\d{2})/.exec(minAllowedDate)
    if (!match) return null
    return ymdNum(Number(match[1]), Number(match[2]) - 1, Number(match[3]))
  }, [minAllowedDate])

  /** En <sm las esferas son más chicas para que 7 columnas respiren en celulares estrechos. */
  const cell =
    compact
      ? 'min-h-8 min-w-0 rounded-full text-[10px] font-semibold sm:min-h-9 sm:text-[11px] md:min-h-10'
      : 'min-h-10 min-w-0 rounded-full text-[11px] font-semibold sm:min-h-11 sm:text-xs md:min-h-12 md:text-sm'

  return (
    <div
      className={cn(
        'bloomora-goal-tracker-grid w-full',
        variant === 'card' &&
          cn(
            'rounded-[20px] bg-[color:var(--bloomora-cal-surface)] p-3 shadow-[0_6px_22px_rgba(91,74,140,0.06)] ring-1 ring-[color:var(--bloomora-border)] sm:rounded-[22px] sm:p-4',
          ),
        variant === 'plain' && 'pt-1',
      )}
    >
      {showMonthBanner ? (
        <div className="mb-3 sm:mb-4">
          {monthNavigation ? (
            <MonthNavPill
              year={year}
              monthIndex0={monthIndex0}
              onPrev={monthNavigation.onPrev}
              onNext={monthNavigation.onNext}
              compact={compact}
            />
          ) : (
            <div className="flex justify-center">
              <span className="bloomora-tracker-month-staticpill rounded-full bg-[color:var(--bloomora-surface-2)] px-4 py-1.5 text-sm font-semibold capitalize tracking-tight text-[color:var(--bloomora-text)] shadow-sm ring-1 ring-[color:var(--bloomora-border)]">
                {monthLabelEs(year, monthIndex0)}
              </span>
            </div>
          )}
        </div>
      ) : null}

      <div
        className={cn(
          'grid grid-cols-7',
          /* ≥~10px entre círculos: más aire que antes (pedido mín. +6px respecto al layout muy junto) */
          compact
            ? 'gap-x-3 gap-y-3 sm:gap-x-3.5 sm:gap-y-3.5 md:gap-x-4 md:gap-y-4'
            : 'gap-x-3 gap-y-3 sm:gap-x-[1.05rem] sm:gap-y-[1.05rem]',
        )}
      >
        {WD_LABELS.map((label) => (
          <div
            key={label}
            className="bloomora-tracker-wd-label flex min-h-6 items-center justify-center text-[10px] font-bold uppercase tracking-wide text-bloomora-text-muted/75 sm:min-h-7 sm:text-[11px]"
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
                  className={cn(
                    cell,
                    'pointer-events-none invisible mx-auto flex aspect-square max-w-[2.375rem] sm:max-w-[3rem] md:max-w-[3.25rem]',
                  )}
                  aria-hidden
                />
              )
            }

            const complete = done.has(day)
            const cellNum = ymdNum(year, monthIndex0, day)
            const isTodayCell = cellNum === todayNum
            const future = cellNum > todayNum
            const markable = cellNum === todayNum || cellNum === yesterdayNum
            const beforeGoalStart = minNum != null && cellNum < minNum
            const inFlight = pending.has(day)
            const locked = !unrestricted && (future || !markable || beforeGoalStart)
            const interactive =
              !readOnly &&
              !!onToggleDay &&
              (unrestricted || (markable && !beforeGoalStart)) &&
              !inFlight

            return (
              <button
                key={key}
                type="button"
                disabled={!interactive}
                aria-busy={inFlight || undefined}
                data-complete={complete ? 'true' : 'false'}
                data-today={isTodayCell ? 'true' : 'false'}
                data-pending={inFlight ? 'true' : 'false'}
                data-locked={locked && !complete ? 'true' : 'false'}
                data-future={future ? 'true' : 'false'}
                onClick={() => onToggleDay?.(day, !complete)}
                style={complete ? getCompletedCellStyle(swatch) : undefined}
                className={cn(
                  cell,
                  'mx-auto flex aspect-square max-w-[2.375rem] items-center justify-center transition-all duration-200 ease-out sm:max-w-[3rem] md:max-w-[3.25rem]',
                  'focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-bloomora-lilac',
                  inFlight && 'animate-pulse cursor-wait',
                  complete &&
                    'scale-[1.02] hover:scale-[1.05] hover:brightness-[1.03] active:scale-95',
                  !complete &&
                    cn(
                      'bg-[color:var(--bloomora-day-bg)] text-[color:var(--bloomora-day-fg)] shadow-[inset_0_0_0_1px_var(--bloomora-day-border)]',
                      locked &&
                        'border border-dashed border-[color:var(--bloomora-border)] bg-transparent text-[color:var(--bloomora-day-locked-fg)] shadow-none',
                      interactive &&
                        'hover:scale-105 hover:brightness-110 hover:shadow-md active:scale-95',
                    ),
                  isTodayCell &&
                    !complete &&
                    'font-extrabold shadow-[0_0_0_2px_var(--bloomora-cal-surface),0_0_0_4px_var(--bloomora-day-today)]',
                  isTodayCell &&
                    complete &&
                    'ring-2 ring-[color:var(--bloomora-day-today)] ring-offset-2 ring-offset-[color:var(--bloomora-cal-surface)]',
                  readOnly && 'cursor-default opacity-90',
                )}
                aria-label={
                  beforeGoalStart && !complete
                    ? `Día ${day}, anterior al inicio de la meta`
                    : complete
                    ? `Día ${day}, marcado. Quitar`
                    : `Marcar día ${day} como avanzado`
                }
              >
                {complete ? (
                  <span
                    className="text-xs drop-shadow-sm sm:text-sm md:text-base [text-shadow:0_1px_2px_rgba(0,0,0,0.12)]"
                    aria-hidden
                  >
                    ✓
                  </span>
                ) : (
                  <span>{day}</span>
                )}
              </button>
            )
          }),
        )}
      </div>
    </div>
  )
})
