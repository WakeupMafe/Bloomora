import { cn } from '@/utils/cn'

type Period = 'AM' | 'PM'

type Time12hPickerProps = {
  value: string // "HH:MM" en 24h
  onChange: (value24h: string) => void
  minuteStep?: number
  className?: string
}

function parse24h(value: string): { hour12: number; minute: number; period: Period } {
  const match = /^(\d{1,2}):(\d{2})$/.exec((value || '').trim())
  const h24 = match ? Math.min(23, Math.max(0, Number(match[1]))) : 7
  const minute = match ? Math.min(59, Math.max(0, Number(match[2]))) : 30
  const period: Period = h24 >= 12 ? 'PM' : 'AM'
  const hour12 = h24 % 12 === 0 ? 12 : h24 % 12
  return { hour12, minute, period }
}

function to24h(hour12: number, minute: number, period: Period): string {
  let h24 = hour12 % 12
  if (period === 'PM') h24 += 12
  return `${String(h24).padStart(2, '0')}:${String(minute).padStart(2, '0')}`
}

const HOURS_12 = [12, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]

const selectClass =
  'appearance-none cursor-pointer rounded-xl bg-transparent px-2 py-1.5 text-center text-sm font-semibold text-bloomora-deep outline-none transition hover:bg-[color:var(--bloomora-surface-3)] focus-visible:ring-2 focus-visible:ring-[color:var(--bloomora-focus)]'

export function Time12hPicker({
  value,
  onChange,
  minuteStep = 1,
  className,
}: Time12hPickerProps) {
  const { hour12, minute, period } = parse24h(value)
  const step = Math.max(1, Math.min(30, minuteStep))

  const minutes: number[] = []
  for (let m = 0; m < 60; m += step) minutes.push(m)
  if (!minutes.includes(minute)) {
    minutes.push(minute)
    minutes.sort((a, b) => a - b)
  }

  return (
    <div
      className={cn(
        'inline-flex min-h-11 w-fit max-w-full flex-wrap items-center gap-1.5 rounded-2xl border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] px-2.5 py-1.5',
        className,
      )}
    >
      <div className="inline-flex items-center gap-0.5">
        <select
          aria-label="Hora"
          value={hour12}
          onChange={(e) => onChange(to24h(Number(e.target.value), minute, period))}
          className={selectClass}
        >
          {HOURS_12.map((h) => (
            <option key={h} value={h}>
              {String(h).padStart(2, '0')}
            </option>
          ))}
        </select>
        <span className="select-none text-sm font-bold text-bloomora-text-muted" aria-hidden>
          :
        </span>
        <select
          aria-label="Minutos"
          value={minute}
          onChange={(e) => onChange(to24h(hour12, Number(e.target.value), period))}
          className={selectClass}
        >
          {minutes.map((m) => (
            <option key={m} value={m}>
              {String(m).padStart(2, '0')}
            </option>
          ))}
        </select>
      </div>

      <div
        role="group"
        aria-label="Periodo AM o PM"
        className="inline-flex rounded-xl bg-[color:var(--bloomora-surface-2)] p-0.5 ring-1 ring-[color:var(--bloomora-border)]"
      >
        {(['AM', 'PM'] as const).map((p) => {
          const active = period === p
          return (
            <button
              key={p}
              type="button"
              aria-pressed={active}
              onClick={() => onChange(to24h(hour12, minute, p))}
              className={cn(
                'min-h-8 rounded-lg px-2.5 text-xs font-bold tracking-wide transition focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-1 focus-visible:outline-[color:var(--bloomora-focus)]',
                active
                  ? 'bg-[color:var(--bloomora-accent)] text-[color:var(--bloomora-accent-on)] shadow-sm'
                  : 'text-bloomora-text-muted hover:text-bloomora-deep',
              )}
            >
              {p}
            </button>
          )
        })}
      </div>
    </div>
  )
}
