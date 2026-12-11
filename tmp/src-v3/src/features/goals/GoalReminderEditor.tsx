import { useEffect, useId, useState } from 'react'
import { Button } from '@/components/ui/Button'
import { Time12hPicker } from '@/components/ui/Time12hPicker'
import { GOAL_ALARM_SOUNDS, previewGoalAlarmSound } from '@/lib/goalAlarmSounds'
import { cn } from '@/utils/cn'

export type GoalReminderValue = {
  enabled: boolean
  time: string // "HH:MM", ej. "07:30"
  days: number[] // vacío = todos los días; ISO 1=L .. 7=D
  sound: string
}

type GoalReminderEditorProps = {
  mode?: 'inline' | 'card'
  value: GoalReminderValue
  onChange?: (next: GoalReminderValue) => void
  onSave?: (next: GoalReminderValue) => void
}

const DAY_CHIPS = [
  { n: 1, label: 'L', name: 'lunes' },
  { n: 2, label: 'M', name: 'martes' },
  { n: 3, label: 'X', name: 'miércoles' },
  { n: 4, label: 'J', name: 'jueves' },
  { n: 5, label: 'V', name: 'viernes' },
  { n: 6, label: 'S', name: 'sábado' },
  { n: 7, label: 'D', name: 'domingo' },
] as const

const fieldLabelClass =
  'text-xs font-semibold text-[color:var(--bloomora-text-muted)]'

function snapshot(value: GoalReminderValue): GoalReminderValue {
  return {
    enabled: value.enabled,
    time: value.time || '07:30',
    days: value.days.length > 0 && value.days.length < 7 ? [...value.days] : [],
    sound: value.sound || 'amanecer',
  }
}

function formatTime12hSummary(hhmm: string): string {
  const [hRaw, mRaw] = (hhmm || '07:30').split(':')
  const h24 = Number(hRaw)
  const min = (mRaw ?? '00').padStart(2, '0')
  if (!Number.isFinite(h24)) return '7:30 AM'
  const period = h24 >= 12 ? 'PM' : 'AM'
  const h12 = h24 % 12 === 0 ? 12 : h24 % 12
  return `${h12}:${min} ${period}`
}

function formatDaysSummary(days: number[]): string {
  if (days.length === 0 || days.length >= 7) return 'Todos los días'
  return DAY_CHIPS.filter((d) => days.includes(d.n))
    .map((d) => d.label)
    .join(', ')
}

export function GoalReminderEditor({
  mode = 'inline',
  value,
  onChange,
  onSave,
}: GoalReminderEditorProps) {
  const labelId = useId()
  const isCard = mode === 'card'
  const daysKey = value.days.join(',')
  const [draft, setDraft] = useState(() => snapshot(value))
  const [expanded, setExpanded] = useState(!isCard)

  useEffect(() => {
    if (!isCard) return
    setDraft(
      snapshot({
        enabled: value.enabled,
        time: value.time,
        days: daysKey ? daysKey.split(',').map(Number) : [],
        sound: value.sound,
      }),
    )
  }, [isCard, value.enabled, value.time, value.sound, daysKey])

  const current = isCard ? draft : snapshot(value)

  const commit = (next: GoalReminderValue) => {
    const normalized = snapshot(next)
    if (isCard) setDraft(normalized)
    else onChange?.(normalized)
  }

  const toggle = () => {
    const enabled = !current.enabled
    commit({ ...current, enabled, time: current.time || '07:30' })
    if (isCard) setExpanded(true)
    if (
      enabled &&
      typeof Notification !== 'undefined' &&
      Notification.permission === 'default'
    ) {
      void Notification.requestPermission()
    }
  }

  const selectAllDays = () => {
    if (current.days.length === 0) return
    commit({ ...current, days: [] })
  }

  const toggleDay = (day: number) => {
    if (current.days.length === 0) {
      commit({ ...current, days: [day] })
      return
    }
    const next = current.days.includes(day)
      ? current.days.filter((d) => d !== day)
      : [...current.days, day]
    commit({ ...current, days: next })
  }

  const isOpen = !isCard || expanded
  const collapsedSummary = current.enabled
    ? `${formatTime12hSummary(current.time)} · ${formatDaysSummary(current.days)}`
    : 'Desactivado'

  return (
    <div
      className={cn(
        'grid w-full min-w-0 gap-3',
        isCard &&
          'overflow-hidden rounded-2xl border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] p-4 shadow-[var(--bloomora-card-shadow)]',
      )}
    >
      <div className="flex min-w-0 items-start justify-between gap-3">
        {isCard ? (
          <button
            type="button"
            onClick={() => setExpanded((prev) => !prev)}
            aria-expanded={expanded}
            className="flex min-w-0 flex-1 items-start gap-2.5 text-left focus:outline-none focus-visible:ring-2 focus-visible:ring-[color:var(--bloomora-focus)] rounded-xl touch-manipulation"
          >
            <svg
              viewBox="0 0 20 20"
              fill="none"
              aria-hidden="true"
              className={cn(
                'mt-0.5 size-6 shrink-0 transition-none',
                expanded
                  ? 'rotate-180 text-[color:var(--bloomora-text-muted)]'
                  : 'text-[color:var(--bloomora-text)]',
              )}
            >
              <path
                d="M5.5 7.5L10 12l4.5-4.5"
                stroke="currentColor"
                strokeWidth="1.8"
                strokeLinecap="round"
                strokeLinejoin="round"
              />
            </svg>
            <div className="min-w-0 flex-1">
              <p
                id={labelId}
                className="text-sm font-semibold text-[color:var(--bloomora-text)]"
              >
                Recordatorio tipo alarma
              </p>
              <p
                className={cn(
                  'mt-0.5 text-xs leading-relaxed text-[color:var(--bloomora-text-muted)]',
                  !expanded && 'truncate',
                )}
              >
                {expanded
                  ? 'Solo sonará si a esa hora todavía no la has marcado como hecha hoy.'
                  : collapsedSummary}
              </p>
            </div>
          </button>
        ) : (
          <div className="min-w-0">
            <p
              id={labelId}
              className="text-sm font-semibold text-[color:var(--bloomora-text)]"
            >
              Recordatorio tipo alarma
            </p>
            <p className="mt-1 text-xs leading-relaxed text-[color:var(--bloomora-text-muted)]">
              Solo sonará si a esa hora todavía no la has marcado como hecha hoy.
            </p>
          </div>
        )}
        <button
          type="button"
          role="switch"
          aria-checked={current.enabled}
          aria-labelledby={labelId}
          onClick={toggle}
          className={cn(
            'relative h-8 w-[3.25rem] shrink-0 rounded-full transition focus:outline-none focus-visible:ring-2 focus-visible:ring-[color:var(--bloomora-focus)]',
            current.enabled
              ? 'bg-[color:var(--bloomora-accent)]'
              : 'bg-[color:var(--bloomora-border-strong)]',
          )}
        >
          <span
            className={cn(
              'absolute top-1 size-6 rounded-full bg-[color:var(--bloomora-surface-1)] shadow-sm transition-transform',
              current.enabled ? 'left-1 translate-x-[1.35rem]' : 'left-1 translate-x-0',
            )}
            aria-hidden
          />
        </button>
      </div>

      {isOpen && current.enabled ? (
        <div className="grid min-w-0 gap-3">
          <div className="grid gap-1.5">
            <span className={fieldLabelClass}>Hora</span>
            <Time12hPicker
              value={current.time || '07:30'}
              onChange={(nextTime) => commit({ ...current, time: nextTime || '07:30' })}
              minuteStep={1}
            />
          </div>

          <div className="grid gap-2">
            <span className={fieldLabelClass}>Días</span>
            <button
              type="button"
              aria-pressed={current.days.length === 0}
              onClick={selectAllDays}
              className={cn(
                'inline-flex min-h-11 w-fit items-center rounded-full px-4 text-sm font-semibold ring-1 transition focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[color:var(--bloomora-focus)]',
                current.days.length === 0
                  ? 'bg-[color:var(--bloomora-accent)] text-[color:var(--bloomora-accent-on)] ring-transparent'
                  : 'bg-[color:var(--bloomora-surface-1)] text-[color:var(--bloomora-accent)] ring-[color:var(--bloomora-border)]',
              )}
            >
              Todos los días
            </button>
            <div
              className="grid grid-cols-[repeat(auto-fit,minmax(2.75rem,1fr))] gap-2"
              role="group"
              aria-label="Días del recordatorio"
            >
              {DAY_CHIPS.map((day) => {
                const active = current.days.includes(day.n)
                return (
                  <button
                    key={day.n}
                    type="button"
                    aria-pressed={active}
                    aria-label={day.name}
                    onClick={() => toggleDay(day.n)}
                    className={cn(
                      'inline-flex min-h-11 items-center justify-center rounded-full text-sm font-semibold ring-1 transition focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[color:var(--bloomora-focus)]',
                      active
                        ? 'bg-[color:var(--bloomora-accent)] text-[color:var(--bloomora-accent-on)] ring-transparent'
                        : 'bg-[color:var(--bloomora-surface-1)] text-[color:var(--bloomora-accent)] ring-[color:var(--bloomora-border)]',
                    )}
                  >
                    {day.label}
                  </button>
                )
              })}
            </div>
          </div>

          <div className="flex flex-wrap items-end gap-2.5">
            <label className="grid w-full max-w-[16rem] gap-1.5">
              <span className={fieldLabelClass}>Tono</span>
              <div className="relative">
                <select
                  value={current.sound || 'amanecer'}
                  onChange={(e) => commit({ ...current, sound: e.target.value })}
                  className="min-h-11 w-full appearance-none rounded-2xl border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] py-2 pl-4 pr-10 text-sm font-semibold text-bloomora-deep outline-none transition hover:border-[color:var(--bloomora-accent)]/50 focus-visible:ring-2 focus-visible:ring-[color:var(--bloomora-focus)]"
                >
                  {GOAL_ALARM_SOUNDS.map((sound) => (
                    <option key={sound.id} value={sound.id}>
                      {sound.label}
                    </option>
                  ))}
                </select>
                <svg
                  viewBox="0 0 20 20"
                  fill="none"
                  aria-hidden="true"
                  className="pointer-events-none absolute right-3.5 top-1/2 size-4 -translate-y-1/2 text-bloomora-text-muted"
                >
                  <path
                    d="M5.5 7.5L10 12l4.5-4.5"
                    stroke="currentColor"
                    strokeWidth="1.8"
                    strokeLinecap="round"
                    strokeLinejoin="round"
                  />
                </svg>
              </div>
            </label>
            <button
              type="button"
              onClick={() => previewGoalAlarmSound(current.sound)}
              className="inline-flex min-h-11 items-center rounded-2xl border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] px-4 text-sm font-semibold text-[color:var(--bloomora-accent)] transition hover:bg-[color:var(--bloomora-surface-3)] focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[color:var(--bloomora-focus)]"
            >
              Probar
            </button>
          </div>
        </div>
      ) : null}

      {isCard && isOpen ? (
        <div className="flex justify-end">
          <Button
            type="button"
            size="sm"
            onClick={() => {
              onSave?.(current)
              setExpanded(false)
            }}
          >
            Guardar recordatorio
          </Button>
        </div>
      ) : null}
    </div>
  )
}
