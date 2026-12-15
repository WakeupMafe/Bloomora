import { type ReactNode, useId, useState } from 'react'
import { bloomoraInputClass } from '@/components/ui/formControls'
import { WEEKDAY_SHORT } from '@/features/rutinas/rutinaRecurrence'
import type { RutinaRow } from '@/types/rutinas'
import { cn } from '@/utils/cn'

/** Opciones del menú "¿Cada cuánto?". Se traducen a frequency / weekdays / is_flexible al guardar. */
export type FrequencyMode = 'daily' | 'days' | 'biweekly' | 'monthly' | 'intraday'

export type IntervalMinOption = 30 | 120 | 240 | 480

export const ALL_WEEKDAYS: number[] = [1, 2, 3, 4, 5, 6, 7]

export const INTERVAL_OPTIONS: {
  value: IntervalMinOption
  label: string
  hint: string
}[] = [
  { value: 30, label: 'Cada 30 minutos', hint: 'Avisos frecuentes a lo largo del día' },
  { value: 120, label: 'Cada 2 horas', hint: 'Un recordatorio cada dos horas' },
  { value: 240, label: 'Cada 4 horas', hint: 'Un recordatorio cada cuatro horas' },
  { value: 480, label: 'Cada 8 horas', hint: 'Tres avisos al día, más espaciados' },
]

const WEEKDAY_LETTER = ['L', 'M', 'X', 'J', 'V', 'S', 'D'] as const
const WEEKDAY_FULL = [
  'Lunes',
  'Martes',
  'Miércoles',
  'Jueves',
  'Viernes',
  'Sábado',
  'Domingo',
] as const

/** Rutina existente -> opción del menú. Nueva rutina = Diariamente. */
export function modeFromRutina(r: RutinaRow | null): FrequencyMode {
  if (!r) return 'daily'
  if (r.frequency === 'intraday') return 'intraday'
  if (r.frequency === 'biweekly') return 'biweekly'
  if (r.frequency === 'monthly') return 'monthly'
  return !r.is_flexible && r.weekdays.length === 7 ? 'daily' : 'days'
}

export type FieldIconName =
  | 'sun'
  | 'cal15'
  | 'month'
  | 'days'
  | 'intraday'
  | 'check'
  | 'chevron'
  | 'chevronUp'
  | 'clock'
  | 'noClock'
  | 'alarm'
  | 'range'
  | 'spark'
  | 'flower'
  | 'x'

const ICON_PATHS: Record<FieldIconName, ReactNode> = {
  sun: (
    <>
      <circle cx="12" cy="12" r="4" />
      <path d="M12 2.5v2M12 19.5v2M2.5 12h2M19.5 12h2M5.3 5.3l1.4 1.4M17.3 17.3l1.4 1.4M5.3 18.7l1.4-1.4M17.3 6.7l1.4-1.4" />
    </>
  ),
  cal15: (
    <>
      <rect x="3.5" y="4.5" width="17" height="16" rx="3" />
      <path d="M8 2.75v3.5M16 2.75v3.5M3.5 9.5h17M8 15h8M14 13l2 2-2 2" />
    </>
  ),
  month: (
    <>
      <rect x="3.5" y="4.5" width="17" height="16" rx="3" />
      <path d="M8 2.75v3.5M16 2.75v3.5M3.5 9.5h17M12 12.5v5M10 13.6l2-1.1" />
    </>
  ),
  days: (
    <>
      <rect x="3.5" y="4.5" width="17" height="16" rx="3" />
      <path d="M8 2.75v3.5M16 2.75v3.5M3.5 9.5h17" />
      <circle cx="8" cy="13.5" r=".9" fill="currentColor" />
      <circle cx="12" cy="13.5" r=".9" fill="currentColor" />
      <circle cx="16" cy="13.5" r=".9" fill="currentColor" />
      <circle cx="8" cy="17" r=".9" fill="currentColor" />
    </>
  ),
  intraday: (
    <>
      <circle cx="12" cy="12" r="8.5" />
      <path d="M12 7.5V12l3.2 1.9" />
      <path d="M16.8 5.2a8.5 8.5 0 0 1 0 13.6M7.2 5.2a8.5 8.5 0 0 0 0 13.6" />
    </>
  ),
  check: <path d="m5 12.5 4.5 4.5L19 7.5" />,
  chevron: <path d="m6 9 6 6 6-6" />,
  chevronUp: <path d="m6 15 6-6 6 6" />,
  clock: (
    <>
      <circle cx="12" cy="12" r="8.5" />
      <path d="M12 7.5V12l3 2" />
    </>
  ),
  noClock: (
    <>
      <circle cx="12" cy="12" r="8.5" />
      <path d="M12 7.5V12l3 2M4.5 4.5l15 15" />
    </>
  ),
  alarm: (
    <>
      <circle cx="12" cy="13" r="7" />
      <path d="M12 10v3.2l2.2 1.3M9 3.8 6.6 6.2M15 3.8l2.4 2.4" />
    </>
  ),
  range: (
    <>
      <path d="M4 12h16" />
      <circle cx="5" cy="12" r="2" />
      <circle cx="19" cy="12" r="2" />
    </>
  ),
  spark: <path d="M12 3.5 13.8 9l5.7 1.8-5.7 1.8L12 18.3l-1.8-5.7L4.5 10.8 10.2 9 12 3.5Z" />,
  flower: (
    <>
      <circle cx="12" cy="9" r="2.2" />
      <path d="M12 6.8c-2.6-3.6 2.6-3.6 0 0ZM12 11.2c-2.6 3.6 2.6 3.6 0 0ZM9.8 9c-3.6-2.6-3.6 2.6 0 0ZM14.2 9c3.6-2.6 3.6 2.6 0 0Z" />
      <path d="M12 13.5V21M12 17.5c-2.4 0-3.6-1.2-3.8-2.6 1.9-.2 3.3.8 3.8 2.6Z" />
    </>
  ),
  x: <path d="m6 6 12 12M18 6 6 18" />,
}

export function FieldIcon({
  name,
  className,
}: {
  name: FieldIconName
  className?: string
}) {
  return (
    <svg
      className={cn('size-5 shrink-0', className)}
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth="1.8"
      strokeLinecap="round"
      strokeLinejoin="round"
      aria-hidden="true"
    >
      {ICON_PATHS[name]}
    </svg>
  )
}

const onGradient =
  'border-transparent bg-[linear-gradient(135deg,var(--bloomora-btn-from),var(--bloomora-btn-to))] text-[color:var(--bloomora-on-accent)] shadow-sm'

const FREQUENCY_OPTIONS: {
  id: FrequencyMode
  label: string
  hint: string
  icon: FieldIconName
}[] = [
  { id: 'daily', label: 'Diariamente', hint: 'Todos los días, de lunes a domingo', icon: 'sun' },
  {
    id: 'intraday',
    label: 'Varias veces en el día',
    hint: 'Cada 30 min, 2 h, 4 h u 8 h, en el rango que elijas',
    icon: 'intraday',
  },
  { id: 'biweekly', label: 'Cada 15 días', hint: 'Cada 2 semanas, en los días que elijas', icon: 'cal15' },
  { id: 'monthly', label: 'Cada mes', hint: 'Una vez al mes, el día que elijas', icon: 'month' },
  { id: 'days', label: 'Elegir días de la semana', hint: 'Por ejemplo, solo lunes, miércoles y viernes', icon: 'days' },
]

/** Menú desplegable de frecuencia (lista en flujo normal, sin popover que se corte). */
export function FrequencySelect({
  value,
  onChange,
}: {
  value: FrequencyMode
  onChange: (mode: FrequencyMode) => void
}) {
  const [open, setOpen] = useState(false)
  const listId = useId()
  const current = FREQUENCY_OPTIONS.find((o) => o.id === value) ?? FREQUENCY_OPTIONS[0]

  return (
    <div
      className="grid gap-2"
      onKeyDown={(e) => {
        if (e.key === 'Escape' && open) {
          e.preventDefault()
          e.stopPropagation()
          setOpen(false)
        }
      }}
    >
      <button
        type="button"
        aria-haspopup="listbox"
        aria-expanded={open}
        aria-controls={listId}
        onClick={() => setOpen((o) => !o)}
        className={cn(
          'flex min-h-[46px] w-full items-center gap-2 rounded-2xl border border-[color:var(--bloomora-border-strong)] bg-[color:var(--bloomora-surface-2)] px-[13px] text-left text-[0.9375rem] font-bold text-[color:var(--bloomora-text)] transition focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[color:var(--bloomora-focus)]',
          open && 'shadow-[0_0_0_4px_color-mix(in_srgb,var(--bloomora-focus)_35%,transparent)]',
        )}
      >
        <FieldIcon name={current.icon} className="size-4 text-[color:var(--bloomora-accent)]" />
        <span className="min-w-0 flex-1 truncate">{current.label}</span>
        <FieldIcon
          name={open ? 'chevronUp' : 'chevron'}
          className="size-4 text-[color:var(--bloomora-text-muted)]"
        />
      </button>

      {open ? (
        <div
          id={listId}
          role="listbox"
          aria-label="Frecuencia"
          className="grid gap-0.5 rounded-2xl border border-[color:var(--bloomora-border-strong)] bg-[color:var(--bloomora-surface-1)] p-1.5 shadow-lg"
        >
          {FREQUENCY_OPTIONS.map((o) => {
            const selected = o.id === value
            return (
              <button
                key={o.id}
                type="button"
                role="option"
                aria-selected={selected}
                onClick={() => {
                  onChange(o.id)
                  setOpen(false)
                }}
                className={cn(
                  'flex min-h-11 w-full items-center gap-[13px] rounded-xl px-[13px] py-2 text-left transition hover:bg-[color:var(--bloomora-surface-3)]',
                  selected && 'bg-[color:var(--bloomora-surface-3)]',
                )}
              >
                <FieldIcon name={o.icon} className="text-[color:var(--bloomora-accent)]" />
                <span className="min-w-0 flex-1">
                  <span className="block text-sm font-bold leading-tight text-[color:var(--bloomora-text)]">
                    {o.label}
                  </span>
                  <span className="block text-xs font-semibold text-[color:var(--bloomora-text-muted)]">
                    {o.hint}
                  </span>
                </span>
                {selected ? (
                  <FieldIcon name="check" className="size-4 text-[color:var(--bloomora-accent)]" />
                ) : null}
              </button>
            )
          })}
        </div>
      ) : null}
    </div>
  )
}

/** Lista de una sola opción: intervalo intradía. */
export function IntervalPicker({
  value,
  onChange,
}: {
  value: IntervalMinOption
  onChange: (value: IntervalMinOption) => void
}) {
  return (
    <div
      role="radiogroup"
      aria-label="Cada cuánto en el día"
      className="grid gap-0.5 rounded-2xl border border-[color:var(--bloomora-border-strong)] bg-[color:var(--bloomora-surface-1)] p-1.5"
    >
      {INTERVAL_OPTIONS.map((o) => {
        const selected = o.value === value
        return (
          <button
            key={o.value}
            type="button"
            role="radio"
            aria-checked={selected}
            onClick={() => onChange(o.value)}
            className={cn(
              'flex min-h-11 w-full items-center gap-[13px] rounded-xl px-[13px] py-2 text-left transition hover:bg-[color:var(--bloomora-surface-3)]',
              selected && 'bg-[color:var(--bloomora-surface-3)]',
            )}
          >
            <FieldIcon name="intraday" className="text-[color:var(--bloomora-accent)]" />
            <span className="min-w-0 flex-1">
              <span className="block text-sm font-bold leading-tight text-[color:var(--bloomora-text)]">
                {o.label}
              </span>
              <span className="block text-xs font-semibold text-[color:var(--bloomora-text-muted)]">
                {o.hint}
              </span>
            </span>
            {selected ? (
              <FieldIcon name="check" className="size-4 text-[color:var(--bloomora-accent)]" />
            ) : null}
          </button>
        )
      })}
    </div>
  )
}

/** L M X J V S D (1 = lunes … 7 = domingo). Bloque propio, distinto de la frecuencia. */
export function WeekdayPicker({
  value,
  onToggle,
  hint,
}: {
  value: number[]
  onToggle: (day: number) => void
  hint?: string
}) {
  const sorted = [...value].sort((a, b) => a - b)
  const summary =
    sorted.length === 7
      ? 'Los 7 días'
      : sorted.length === 0
        ? 'Ningún día'
        : `${sorted.length} ${sorted.length === 1 ? 'día' : 'días'}: ${sorted
            .map((d) => WEEKDAY_SHORT[d - 1])
            .join(', ')}`

  return (
    <div className="grid gap-2 rounded-2xl border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-3)] p-[13px]">
      <div className="flex flex-wrap items-baseline justify-between gap-2">
        <span className="text-sm font-bold text-[color:var(--bloomora-text)]">¿Qué días?</span>
        <span className="text-xs font-semibold text-[color:var(--bloomora-text-muted)]">
          {summary}
        </span>
      </div>
      <div role="group" aria-label="Días de la semana" className="grid grid-cols-7 gap-2">
        {WEEKDAY_LETTER.map((letter, i) => {
          const day = i + 1
          const on = value.includes(day)
          return (
            <button
              key={letter + day}
              type="button"
              aria-pressed={on}
              aria-label={WEEKDAY_FULL[i]}
              onClick={() => onToggle(day)}
              className={cn(
                'grid aspect-square min-h-9 w-full place-items-center rounded-full border text-sm font-bold transition',
                on
                  ? onGradient
                  : 'border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] text-[color:var(--bloomora-accent)] hover:bg-[color:var(--bloomora-surface-2)]',
              )}
            >
              {letter}
            </button>
          )
        })}
      </div>
      {hint ? (
        <p className="text-xs font-semibold text-[color:var(--bloomora-text-muted)]">{hint}</p>
      ) : null}
    </div>
  )
}

/** Tarjeta de sección con icono de línea y título. */
export function FormCard({
  icon,
  title,
  dataTour,
  children,
}: {
  icon: FieldIconName
  title: string
  dataTour?: string
  children: ReactNode
}) {
  return (
    <section
      data-tour={dataTour}
      className="grid gap-[13px] rounded-2xl border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-3)] p-[13px]"
    >
      <div className="flex items-center gap-2 text-[color:var(--bloomora-accent)]">
        <FieldIcon name={icon} className="size-4" />
        <span className="text-sm font-bold text-[color:var(--bloomora-text)]">{title}</span>
      </div>
      {children}
    </section>
  )
}

const dateInputClass = cn(bloomoraInputClass, 'min-h-10 bg-[color:var(--bloomora-surface-2)]')
const dateGrid = 'grid grid-cols-[repeat(auto-fit,minmax(min(100%,8.5rem),1fr))] gap-2 pl-[34px]'
const dateLabel = 'text-xs font-bold text-[color:var(--bloomora-text-muted)]'

/** "Del inicio al fin" (hasEnd = true) o "Desde el inicio hasta que lo desactive" (hasEnd = false -> ends_on null). */
export function RangeModePicker({
  hasEnd,
  onHasEndChange,
  startsOn,
  endsOn,
  onStartsOnChange,
  onEndsOnChange,
}: {
  hasEnd: boolean
  onHasEndChange: (hasEnd: boolean) => void
  startsOn: string
  endsOn: string
  onStartsOnChange: (value: string) => void
  onEndsOnChange: (value: string) => void
}) {
  const name = useId()
  const optionClass = (selected: boolean) =>
    cn(
      'grid gap-2 rounded-2xl border bg-[color:var(--bloomora-surface-1)] px-[13px] py-2.5',
      selected
        ? 'border-[color:var(--bloomora-border-strong)] shadow-[0_0_0_1px_var(--bloomora-border-strong)]'
        : 'border-[color:var(--bloomora-border)]',
    )
  const radioLabel =
    'flex min-h-9 cursor-pointer items-center gap-[13px] text-sm font-bold text-[color:var(--bloomora-text)]'
  const radioInput = 'size-5 shrink-0 accent-[var(--bloomora-accent-bg)]'

  return (
    <div role="radiogroup" aria-label="Rango de fechas" className="grid gap-2">
      <div className={optionClass(hasEnd)}>
        <label className={radioLabel}>
          <input
            type="radio"
            name={name}
            className={radioInput}
            checked={hasEnd}
            onChange={() => onHasEndChange(true)}
          />
          Del inicio al fin
        </label>
        {hasEnd ? (
          <div className={dateGrid}>
            <label className="grid gap-1">
              <span className={dateLabel}>Fecha de inicio</span>
              <input
                type="date"
                className={dateInputClass}
                value={startsOn}
                onChange={(e) => onStartsOnChange(e.target.value)}
              />
            </label>
            <label className="grid gap-1">
              <span className={dateLabel}>Fecha de fin</span>
              <input
                type="date"
                className={dateInputClass}
                value={endsOn}
                min={startsOn}
                onChange={(e) => onEndsOnChange(e.target.value)}
              />
            </label>
          </div>
        ) : null}
      </div>

      <div className={optionClass(!hasEnd)}>
        <label className={radioLabel}>
          <input
            type="radio"
            name={name}
            className={radioInput}
            checked={!hasEnd}
            onChange={() => onHasEndChange(false)}
          />
          Desde el inicio hasta que lo desactive
        </label>
        {!hasEnd ? (
          <div className={dateGrid}>
            <label className="grid gap-1">
              <span className={dateLabel}>Fecha de inicio</span>
              <input
                type="date"
                className={dateInputClass}
                value={startsOn}
                onChange={(e) => onStartsOnChange(e.target.value)}
              />
            </label>
          </div>
        ) : null}
      </div>
    </div>
  )
}

/** Modo de horario: rango, sin hora, o alarma puntual. */
export type TimeMode = 'timed' | 'none' | 'alarm'

/** Interruptor Con / Sin / Alarma (intradía: solo Con / Sin). */
export function TimeModeSwitch({
  mode,
  onChange,
  allowAlarm = true,
}: {
  mode: TimeMode
  onChange: (mode: TimeMode) => void
  allowAlarm?: boolean
}) {
  const options: { id: TimeMode; label: string; icon: FieldIconName }[] = allowAlarm
    ? [
        { id: 'timed', label: 'Con horario', icon: 'clock' },
        { id: 'none', label: 'Sin horario', icon: 'noClock' },
        { id: 'alarm', label: 'Alarma', icon: 'alarm' },
      ]
    : [
        { id: 'timed', label: 'Con horario', icon: 'clock' },
        { id: 'none', label: 'Sin horario', icon: 'noClock' },
      ]
  return (
    <div
      role="group"
      aria-label="Horario"
      className={cn(
        'grid gap-0.5 rounded-pill border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-2)] p-1',
        allowAlarm ? 'grid-cols-3' : 'grid-cols-2',
      )}
    >
      {options.map((o) => {
        const active = mode === o.id
        return (
          <button
            key={o.id}
            type="button"
            aria-pressed={active}
            onClick={() => onChange(o.id)}
            className={cn(
              'inline-flex min-h-[36px] min-w-0 items-center justify-center gap-1 whitespace-nowrap rounded-pill border px-[clamp(0.2rem,1.2vw,0.65rem)] text-[clamp(0.65rem,2.7vw,0.8125rem)] font-bold transition',
              active
                ? onGradient
                : 'border-transparent text-[color:var(--bloomora-accent)] hover:bg-[color:var(--bloomora-surface-3)]',
            )}
          >
            <FieldIcon name={o.icon} className="size-[1.05em] shrink-0" />
            <span className="truncate">{o.label}</span>
          </button>
        )
      })}
    </div>
  )
}
