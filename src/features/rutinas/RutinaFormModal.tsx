import { type FormEvent, type ReactNode, useEffect, useId, useState } from 'react'
import { createPortal } from 'react-dom'
import { Button } from '@/components/ui/Button'
import { bloomoraInputClass } from '@/components/ui/formControls'
import { WEEKDAY_SHORT } from '@/features/rutinas/rutinaRecurrence'
import { useBodyScrollLock } from '@/hooks/useBodyScrollLock'
import type { RutinaFrequency, RutinaInput, RutinaRow } from '@/types/rutinas'
import { minutesFromTimeInput, toDateKeyLocal, toTimeInputValue } from '@/utils/agendaTime'
import { cn } from '@/utils/cn'

type RutinaFormModalProps = {
  /** null = crear nueva. Montar con `key` distinto para reiniciar el formulario. */
  initial: RutinaRow | null
  isPending?: boolean
  onClose: () => void
  onSubmit: (input: RutinaInput) => void
}

const FREQUENCIES: { id: RutinaFrequency; label: string }[] = [
  { id: 'weekly', label: 'Semanal' },
  { id: 'biweekly', label: 'Cada 15 días' },
  { id: 'monthly', label: 'Mensual' },
]

const chipBase =
  'inline-flex min-h-10 items-center justify-center rounded-pill border px-3.5 text-sm font-bold transition'
const chipOn =
  'border-transparent bg-[linear-gradient(135deg,var(--bloomora-btn-from),var(--bloomora-btn-to))] text-[color:var(--bloomora-on-accent)] shadow-sm'
const chipOff =
  'border-bloomora-line bg-bloomora-white text-bloomora-violet hover:bg-bloomora-lavender-50'
const inputClass = cn(bloomoraInputClass, 'bg-bloomora-white')
const labelClass = 'text-xs font-bold uppercase tracking-wide text-bloomora-text-muted'
const autoGrid = 'grid grid-cols-[repeat(auto-fit,minmax(min(100%,9.5rem),1fr))] gap-3'

function Chip({
  active,
  onClick,
  children,
  ariaLabel,
}: {
  active: boolean
  onClick: () => void
  children: ReactNode
  ariaLabel?: string
}) {
  return (
    <button
      type="button"
      aria-pressed={active}
      aria-label={ariaLabel}
      onClick={onClick}
      className={cn(chipBase, active ? chipOn : chipOff)}
    >
      {children}
    </button>
  )
}

function CheckRow({
  checked,
  onChange,
  label,
  hint,
}: {
  checked: boolean
  onChange: (v: boolean) => void
  label: string
  hint?: string
}) {
  return (
    <label className="flex cursor-pointer items-start gap-3 rounded-2xl border border-bloomora-line bg-bloomora-white px-4 py-3">
      <input
        type="checkbox"
        className="mt-0.5 size-5 shrink-0 accent-[var(--bloomora-btn-to)]"
        checked={checked}
        onChange={(e) => onChange(e.target.checked)}
      />
      <span className="min-w-0">
        <span className="block text-sm font-bold text-bloomora-deep">{label}</span>
        {hint ? (
          <span className="block text-xs text-bloomora-text-muted">{hint}</span>
        ) : null}
      </span>
    </label>
  )
}

export function RutinaFormModal({
  initial,
  isPending,
  onClose,
  onSubmit,
}: RutinaFormModalProps) {
  useBodyScrollLock(true)
  const titleId = useId()

  const [emoji, setEmoji] = useState(initial?.emoji ?? '')
  const [title, setTitle] = useState(initial?.title ?? '')
  const [notes, setNotes] = useState(initial?.notes ?? '')
  const [frequency, setFrequency] = useState<RutinaFrequency>(initial?.frequency ?? 'weekly')
  const [flexible, setFlexible] = useState(initial?.is_flexible ?? false)
  const [weekdays, setWeekdays] = useState<number[]>(initial?.weekdays ?? [])
  const [monthDay, setMonthDay] = useState(String(initial?.month_day ?? new Date().getDate()))
  const [hasTime, setHasTime] = useState(initial?.start_min != null)
  const [startTime, setStartTime] = useState(
    initial?.start_min != null ? toTimeInputValue(initial.start_min) : '07:00',
  )
  const [endTime, setEndTime] = useState(
    initial?.end_min != null ? toTimeInputValue(initial.end_min) : '08:00',
  )
  const [startsOn, setStartsOn] = useState(initial?.starts_on ?? toDateKeyLocal(new Date()))
  const [hasEnd, setHasEnd] = useState(initial?.ends_on != null)
  const [endsOn, setEndsOn] = useState(initial?.ends_on ?? '')
  const [remindBefore, setRemindBefore] = useState(initial?.remind_before ?? true)
  const [remindSameDay, setRemindSameDay] = useState(initial?.remind_same_day ?? true)
  const [remindAfter, setRemindAfter] = useState(initial?.remind_after ?? true)
  const [autoToHoy, setAutoToHoy] = useState(initial?.auto_to_hoy ?? false)
  const [error, setError] = useState<string | null>(null)

  const isFlex = frequency !== 'biweekly' && flexible
  const needsDays = frequency === 'biweekly' || (frequency === 'weekly' && !isFlex)

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if (e.key === 'Escape') onClose()
    }
    window.addEventListener('keydown', onKey)
    return () => window.removeEventListener('keydown', onKey)
  }, [onClose])

  const toggleDay = (d: number) =>
    setWeekdays((prev) =>
      prev.includes(d) ? prev.filter((x) => x !== d) : [...prev, d].sort((a, b) => a - b),
    )

  const handleSubmit = (e: FormEvent) => {
    e.preventDefault()
    const cleanTitle = title.trim()
    if (!cleanTitle) return setError('Escribe el nombre de la rutina.')
    if (needsDays && weekdays.length === 0) return setError('Elige al menos un día de la semana.')
    const md = Number(monthDay)
    if (frequency === 'monthly' && !isFlex && (!Number.isInteger(md) || md < 1 || md > 31)) {
      return setError('El día del mes debe estar entre 1 y 31.')
    }
    let startMin: number | null = null
    let endMin: number | null = null
    if (hasTime) {
      startMin = minutesFromTimeInput(startTime)
      endMin = minutesFromTimeInput(endTime)
      if (startMin == null || endMin == null || endMin <= startMin) {
        return setError('La hora de fin debe ser después de la hora de inicio.')
      }
    }
    if (!startsOn) return setError('Elige desde cuándo empieza.')
    if (hasEnd && (!endsOn || endsOn < startsOn)) {
      return setError('La fecha de fin debe ser igual o posterior a la de inicio.')
    }
    setError(null)
    onSubmit({
      title: cleanTitle,
      emoji: emoji.trim() || null,
      color: initial?.color ?? null,
      notes: notes.trim() || null,
      frequency,
      weekdays: needsDays ? weekdays : [],
      is_flexible: isFlex,
      month_day: frequency === 'monthly' && !isFlex ? md : null,
      start_min: startMin,
      end_min: endMin,
      starts_on: startsOn,
      ends_on: hasEnd ? endsOn : null,
      remind_before: remindBefore,
      remind_same_day: remindSameDay,
      remind_after: remindAfter,
      auto_to_hoy: isFlex ? false : autoToHoy,
      is_active: initial?.is_active ?? true,
    })
  }

  if (typeof document === 'undefined') return null

  return createPortal(
    <div
      className="fixed inset-0 z-[10080] grid place-items-center bg-slate-950/35 p-[clamp(0.5rem,3vw,1rem)] backdrop-blur-sm"
      onMouseDown={(event) => {
        if (event.target === event.currentTarget) onClose()
      }}
    >
      <form
        role="dialog"
        aria-modal="true"
        aria-labelledby={titleId}
        onSubmit={handleSubmit}
        className="flex max-h-[min(92dvh,54rem)] w-[min(100%,36rem)] flex-col gap-5 overflow-y-auto rounded-3xl border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] p-[clamp(1.125rem,4vw,1.75rem)] shadow-2xl"
      >
        <header>
          <h2 id={titleId} className="text-[clamp(1.125rem,3.5vw,1.375rem)] font-bold text-bloomora-deep">
            {initial ? 'Editar rutina' : 'Nueva rutina'}
          </h2>
          <p className="mt-1 text-sm text-bloomora-text-muted">
            Algo que repites cada semana, cada 15 días o cada mes.
          </p>
        </header>

        <section className="grid gap-2">
          <span className={labelClass}>¿Qué actividad?</span>
          <div className="grid grid-cols-[4.5rem_minmax(0,1fr)] gap-2">
            <input
              className={cn(inputClass, 'px-2 text-center text-xl')}
              value={emoji}
              maxLength={4}
              placeholder="🐶"
              aria-label="Emoji"
              onChange={(e) => setEmoji(e.target.value)}
            />
            <input
              className={inputClass}
              value={title}
              maxLength={120}
              placeholder="Ej: Clase de inglés"
              aria-label="Nombre de la rutina"
              autoFocus
              onChange={(e) => setTitle(e.target.value)}
            />
          </div>
          <textarea
            className={cn(inputClass, 'min-h-20 rounded-2xl')}
            value={notes}
            maxLength={500}
            placeholder="Nota opcional"
            aria-label="Nota"
            onChange={(e) => setNotes(e.target.value)}
          />
        </section>

        <section className="grid gap-3">
          <span className={labelClass}>¿Cada cuánto?</span>
          <div className="flex flex-wrap gap-2">
            {FREQUENCIES.map((f) => (
              <Chip key={f.id} active={frequency === f.id} onClick={() => setFrequency(f.id)}>
                {f.label}
              </Chip>
            ))}
          </div>

          {frequency !== 'biweekly' ? (
            <div className="flex flex-wrap gap-2">
              <Chip active={!flexible} onClick={() => setFlexible(false)}>
                Día fijo
              </Chip>
              <Chip active={flexible} onClick={() => setFlexible(true)}>
                {frequency === 'monthly' ? 'Cualquier día del mes' : 'Cualquier día de la semana'}
              </Chip>
            </div>
          ) : null}

          {needsDays ? (
            <div className="grid grid-cols-[repeat(auto-fit,minmax(3.25rem,1fr))] gap-2">
              {WEEKDAY_SHORT.map((label, i) => (
                <Chip
                  key={label}
                  active={weekdays.includes(i + 1)}
                  onClick={() => toggleDay(i + 1)}
                  ariaLabel={`Día ${label}`}
                >
                  {label}
                </Chip>
              ))}
            </div>
          ) : null}

          {frequency === 'biweekly' ? (
            <p className="text-xs text-bloomora-text-muted">
              Se repite cada 2 semanas desde la fecha de inicio.
            </p>
          ) : null}

          {frequency === 'monthly' && !isFlex ? (
            <label className="grid max-w-[12rem] gap-1">
              <span className="text-sm font-semibold text-bloomora-deep">Día del mes</span>
              <input
                type="number"
                min={1}
                max={31}
                inputMode="numeric"
                className={inputClass}
                value={monthDay}
                onChange={(e) => setMonthDay(e.target.value)}
              />
              <span className="text-xs text-bloomora-text-muted">
                Si el mes es más corto, se usa su último día.
              </span>
            </label>
          ) : null}
        </section>

        <section className="grid gap-3">
          <span className={labelClass}>Horario (opcional)</span>
          <CheckRow checked={hasTime} onChange={setHasTime} label="Tiene horario" />
          {hasTime ? (
            <div className={autoGrid}>
              <label className="grid gap-1">
                <span className="text-sm font-semibold text-bloomora-deep">Desde</span>
                <input type="time" className={inputClass} value={startTime} onChange={(e) => setStartTime(e.target.value)} />
              </label>
              <label className="grid gap-1">
                <span className="text-sm font-semibold text-bloomora-deep">Hasta</span>
                <input type="time" className={inputClass} value={endTime} onChange={(e) => setEndTime(e.target.value)} />
              </label>
            </div>
          ) : null}
        </section>

        <section className="grid gap-3">
          <span className={labelClass}>¿De cuándo a cuándo?</span>
          <div className={autoGrid}>
            <label className="grid gap-1">
              <span className="text-sm font-semibold text-bloomora-deep">Empieza</span>
              <input type="date" className={inputClass} value={startsOn} onChange={(e) => setStartsOn(e.target.value)} />
            </label>
            {hasEnd ? (
              <label className="grid gap-1">
                <span className="text-sm font-semibold text-bloomora-deep">Termina</span>
                <input type="date" className={inputClass} value={endsOn} min={startsOn} onChange={(e) => setEndsOn(e.target.value)} />
              </label>
            ) : null}
          </div>
          <CheckRow
            checked={hasEnd}
            onChange={setHasEnd}
            label="Tiene fecha de fin"
            hint="Después de esa fecha deja de mostrarse y de avisarte."
          />
        </section>

        <section className="grid gap-2">
          <span className={labelClass}>Avisos</span>
          <CheckRow checked={remindBefore} onChange={setRemindBefore} label="Un día antes" hint="Resumen a las 7:00 pm" />
          <CheckRow
            checked={remindSameDay}
            onChange={setRemindSameDay}
            label="El mismo día"
            hint={hasTime ? '30 min antes de empezar' : 'Resumen a las 7:00 am'}
          />
          <CheckRow checked={remindAfter} onChange={setRemindAfter} label="Un día después" hint="9:00 am, solo si no la marcaste como hecha" />
          {isFlex ? (
            <p className="text-xs text-bloomora-text-muted">
              Las rutinas de cualquier día aparecen en Hoy hasta que las marques, sin push.
            </p>
          ) : null}
        </section>

        {!isFlex ? (
          <section className="grid gap-2">
            <span className={labelClass}>Hoy</span>
            <CheckRow
              checked={autoToHoy}
              onChange={setAutoToHoy}
              label="Llevar a Hoy automáticamente"
              hint="Al abrir Hoy, se crea la tarea del día (con su horario si tiene)."
            />
          </section>
        ) : null}

        {error ? (
          <p role="alert" className="rounded-2xl bg-rose-50 px-4 py-2.5 text-sm font-semibold text-rose-600">
            {error}
          </p>
        ) : null}

        <footer className="flex flex-wrap justify-end gap-2">
          <Button variant="ghost" onClick={onClose} disabled={isPending}>
            Cancelar
          </Button>
          <Button type="submit" disabled={isPending}>
            {isPending ? 'Guardando…' : initial ? 'Guardar cambios' : 'Crear rutina'}
          </Button>
        </footer>
      </form>
    </div>,
    document.body,
  )
}
