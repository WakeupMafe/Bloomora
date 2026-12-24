import { type FormEvent, useEffect, useId, useState } from 'react'
import { createPortal } from 'react-dom'
import { Button } from '@/components/ui/Button'
import { Time12hPicker } from '@/components/ui/Time12hPicker'
import { bloomoraInputClass } from '@/components/ui/formControls'
import { RutinaCreateTour, isRutinaCreateTourSeen } from '@/features/rutinas/RutinaCreateTour'
import {
  ALL_WEEKDAYS,
  FormCard,
  FrequencySelect,
  IntervalPicker,
  RangeModePicker,
  TimeModeSwitch,
  WeekdayPicker,
  modeFromRutina,
  type FrequencyMode,
  type IntervalMinOption,
  type TimeMode,
} from '@/features/rutinas/RutinaFormFields'
import { useBodyScrollLock } from '@/hooks/useBodyScrollLock'
import type { RutinaFrequency, RutinaInput, RutinaRow } from '@/types/rutinas'
import {
  formatMinutes12h,
  minutesFromTimeInput,
  toDateKeyLocal,
  toTimeInputValue,
} from '@/utils/agendaTime'
import { cn } from '@/utils/cn'

const DEFAULT_SAME_DAY_MIN = 7 * 60

function timeModeFromRutina(r: RutinaRow | null): TimeMode {
  if (!r) return 'none'
  if (r.alarm_min != null) return 'alarm'
  if (r.start_min != null) return 'timed'
  return 'none'
}

function hintAmPm(totalMinutes: number): string {
  return formatMinutes12h(totalMinutes).replace(' AM', ' am').replace(' PM', ' pm')
}

type RutinaFormModalProps = {
  /** null = crear nueva. Montar con `key` distinto para reiniciar el formulario. */
  initial: RutinaRow | null
  isPending?: boolean
  onClose: () => void
  onSubmit: (input: RutinaInput) => void
}

const inputClass = cn(bloomoraInputClass, 'bg-bloomora-white')
const labelClass = 'text-xs font-bold uppercase tracking-wide text-bloomora-text-muted'
const autoGrid = 'grid grid-cols-[repeat(auto-fit,minmax(min(100%,9.5rem),1fr))] gap-3'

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
  const [mode, setMode] = useState<FrequencyMode>(() => modeFromRutina(initial))
  const [flexible, setFlexible] = useState(initial?.is_flexible ?? false)
  const [weekdays, setWeekdays] = useState<number[]>(
    initial && initial.weekdays.length > 0 ? initial.weekdays : ALL_WEEKDAYS,
  )
  const [intervalMin, setIntervalMin] = useState<IntervalMinOption>(
    () => (initial?.interval_min as IntervalMinOption | null) ?? 240,
  )
  const [showTour, setShowTour] = useState(() => initial === null && !isRutinaCreateTourSeen())
  const [monthDay, setMonthDay] = useState(String(initial?.month_day ?? new Date().getDate()))
  const [timeMode, setTimeMode] = useState<TimeMode>(() => timeModeFromRutina(initial))
  const [startTime, setStartTime] = useState(
    initial?.start_min != null ? toTimeInputValue(initial.start_min) : '07:00',
  )
  const [endTime, setEndTime] = useState(
    initial?.end_min != null ? toTimeInputValue(initial.end_min) : '08:00',
  )
  const [sameDayTime, setSameDayTime] = useState(
    toTimeInputValue(initial?.same_day_min ?? DEFAULT_SAME_DAY_MIN),
  )
  const [alarmTime, setAlarmTime] = useState(
    toTimeInputValue(initial?.alarm_min ?? DEFAULT_SAME_DAY_MIN),
  )
  const [startsOn, setStartsOn] = useState(initial?.starts_on ?? toDateKeyLocal(new Date()))
  const [hasEnd, setHasEnd] = useState(initial?.ends_on != null)
  const [endsOn, setEndsOn] = useState(initial?.ends_on ?? '')
  const [remindBefore, setRemindBefore] = useState(initial?.remind_before ?? true)
  const [remindSameDay, setRemindSameDay] = useState(initial?.remind_same_day ?? true)
  const [remindAfter, setRemindAfter] = useState(initial?.remind_after ?? true)
  const [autoToHoy, setAutoToHoy] = useState(initial?.auto_to_hoy ?? false)
  const [error, setError] = useState<string | null>(null)

  const frequency: RutinaFrequency =
    mode === 'intraday'
      ? 'intraday'
      : mode === 'biweekly'
        ? 'biweekly'
        : mode === 'monthly'
          ? 'monthly'
          : 'weekly'
  const isFlex = (mode === 'days' || mode === 'monthly') && flexible
  const needsDays = mode === 'daily' || mode === 'biweekly' || (mode === 'days' && !isFlex)

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if (e.key === 'Escape' && !e.defaultPrevented && !showTour) onClose()
    }
    window.addEventListener('keydown', onKey)
    return () => window.removeEventListener('keydown', onKey)
  }, [onClose, showTour])

  const toggleDay = (d: number) => {
    if (mode === 'daily') {
      setMode('days')
      setWeekdays(ALL_WEEKDAYS.filter((x) => x !== d))
      return
    }
    setWeekdays((prev) =>
      prev.includes(d) ? prev.filter((x) => x !== d) : [...prev, d].sort((a, b) => a - b),
    )
  }

  const changeMode = (next: FrequencyMode) => {
    setMode(next)
    setFlexible(false)
    setError(null)
    if (next === 'daily') setWeekdays(ALL_WEEKDAYS)
    else if ((next === 'days' || next === 'biweekly') && weekdays.length === 7) setWeekdays([])
    if (next === 'intraday' && timeMode === 'alarm') setTimeMode('none')
  }

  const changeTimeMode = (next: TimeMode) => {
    setTimeMode(next)
    setError(null)
  }

  const handleSubmit = (e: FormEvent) => {
    e.preventDefault()
    const cleanTitle = title.trim()
    if (!cleanTitle) return setError('Escribe el nombre de la rutina.')
    if (needsDays && weekdays.length === 0) return setError('Elige al menos un día de la semana.')
    if (mode === 'intraday' && ![30, 120, 240, 480].includes(intervalMin)) {
      return setError('Elige cada cuánto quieres el aviso en el día.')
    }
    const md = Number(monthDay)
    if (frequency === 'monthly' && !isFlex && (!Number.isInteger(md) || md < 1 || md > 31)) {
      return setError('El día del mes debe estar entre 1 y 31.')
    }
    const effectiveTimeMode: TimeMode =
      mode === 'intraday' && timeMode === 'alarm' ? 'none' : timeMode
    let startMin: number | null = null
    let endMin: number | null = null
    let sameDayMin: number | null = null
    let alarmMin: number | null = null
    if (effectiveTimeMode === 'timed') {
      startMin = minutesFromTimeInput(startTime)
      endMin = minutesFromTimeInput(endTime)
      if (startMin == null || endMin == null || endMin <= startMin) {
        return setError('La hora de fin debe ser después de la hora de inicio.')
      }
    } else if (effectiveTimeMode === 'alarm') {
      alarmMin = minutesFromTimeInput(alarmTime)
      if (alarmMin == null) return setError('Elige la hora de la alarma.')
    } else if (remindSameDay) {
      sameDayMin = minutesFromTimeInput(sameDayTime) ?? DEFAULT_SAME_DAY_MIN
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
      interval_min: frequency === 'intraday' ? intervalMin : null,
      start_min: startMin,
      end_min: endMin,
      same_day_min: sameDayMin,
      alarm_min: alarmMin,
      starts_on: startsOn,
      ends_on: hasEnd ? endsOn : null,
      remind_before: frequency === 'intraday' ? false : remindBefore,
      remind_same_day:
        frequency === 'intraday'
          ? remindSameDay
          : effectiveTimeMode === 'alarm'
            ? false
            : remindSameDay,
      remind_after: frequency === 'intraday' ? false : remindAfter,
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
            Algo que repites varias veces al día, cada semana, cada 15 días o cada mes.
          </p>
        </header>

        <section className="grid gap-2" data-tour="activity">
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

        <section className="grid gap-[13px]" data-tour="frequency">
          <span className={labelClass}>¿Cada cuánto?</span>
          <FrequencySelect value={mode} onChange={changeMode} />

          {mode === 'intraday' ? (
            <div className="grid gap-2">
              <span className="text-sm font-bold text-[color:var(--bloomora-text)]">
                ¿Con qué intervalo?
              </span>
              <IntervalPicker value={intervalMin} onChange={setIntervalMin} />
              <p className="text-xs font-semibold text-[color:var(--bloomora-text-muted)]">
                Solo puedes elegir una opción. El rango de fechas lo defines más abajo.
              </p>
            </div>
          ) : null}

          {mode === 'days' ? (
            <CheckRow
              checked={flexible}
              onChange={setFlexible}
              label="Cualquier día de la semana"
              hint="Una vez por semana, el día que te quede mejor."
            />
          ) : null}

          {needsDays ? (
            <WeekdayPicker
              value={weekdays}
              onToggle={toggleDay}
              hint={
                mode === 'daily'
                  ? 'Todos seleccionados. Si quitas uno, pasa a «Elegir días de la semana».'
                  : 'Toca los días para marcarlos o quitarlos.'
              }
            />
          ) : null}

          {mode === 'biweekly' ? (
            <p className="text-xs text-bloomora-text-muted">
              Se repite cada 2 semanas desde la fecha de inicio.
            </p>
          ) : null}

          {mode === 'monthly' ? (
            <CheckRow
              checked={flexible}
              onChange={setFlexible}
              label="Cualquier día del mes"
              hint="Una vez al mes, sin día fijo."
            />
          ) : null}

          {mode === 'monthly' && !isFlex ? (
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

        <FormCard icon="range" title="Recordarme en este rango" dataTour="range">
          <RangeModePicker
            hasEnd={hasEnd}
            onHasEndChange={(v) => {
              setHasEnd(v)
              if (v && !endsOn) setEndsOn(startsOn)
            }}
            startsOn={startsOn}
            endsOn={endsOn}
            onStartsOnChange={setStartsOn}
            onEndsOnChange={setEndsOn}
          />
          <p className="text-xs font-semibold text-[color:var(--bloomora-text-muted)]">
            {hasEnd
              ? 'Después de la fecha de fin deja de mostrarse y de avisarte.'
              : 'Se repite hasta que tú lo desactives.'}
          </p>
        </FormCard>

        <FormCard icon="clock" title="Horario" dataTour="time">
          <TimeModeSwitch
            mode={mode === 'intraday' && timeMode === 'alarm' ? 'none' : timeMode}
            onChange={changeTimeMode}
            allowAlarm={mode !== 'intraday'}
          />
          {timeMode === 'timed' ? (
            <div className={autoGrid}>
              <div className="grid gap-1">
                <span className="text-sm font-semibold text-bloomora-deep">Desde</span>
                <Time12hPicker value={startTime} onChange={setStartTime} minuteStep={1} />
              </div>
              <div className="grid gap-1">
                <span className="text-sm font-semibold text-bloomora-deep">Hasta</span>
                <Time12hPicker value={endTime} onChange={setEndTime} minuteStep={1} />
              </div>
            </div>
          ) : null}
          {timeMode === 'alarm' && mode !== 'intraday' ? (
            <div className="grid gap-2">
              <div className="grid max-w-[12rem] gap-1">
                <span className="text-sm font-semibold text-bloomora-deep">Hora</span>
                <Time12hPicker value={alarmTime} onChange={setAlarmTime} minuteStep={1} />
              </div>
              <p className="text-xs font-semibold text-[color:var(--bloomora-text-muted)]">
                Suena una sola vez ese día. Puedes posponerla 5 min hasta 3 veces.
              </p>
            </div>
          ) : null}
          {timeMode === 'none' ? (
            <p className="text-xs font-semibold text-[color:var(--bloomora-text-muted)]">
              {mode === 'intraday'
                ? 'Sin horario: los avisos van de 7:00 am a 10:00 pm.'
                : 'Solo te recuerdo ese día, sin hora.'}
            </p>
          ) : null}
          {mode === 'intraday' && timeMode === 'timed' ? (
            <p className="text-xs font-semibold text-[color:var(--bloomora-text-muted)]">
              En intradía, este horario es la ventana donde se repiten los avisos.
            </p>
          ) : null}
        </FormCard>

        <section className="grid gap-2">
          <span className={labelClass}>Avisos</span>
          {mode === 'intraday' ? (
            <CheckRow
              checked={remindSameDay}
              onChange={setRemindSameDay}
              label="Avisos en el intervalo"
              hint="Push cada vez que toque el intervalo elegido, dentro del rango de fechas."
            />
          ) : (
            <>
              <CheckRow checked={remindBefore} onChange={setRemindBefore} label="Un día antes" hint="Resumen a las 7:00 pm" />
              {timeMode !== 'alarm' ? (
                <>
                  <CheckRow
                    checked={remindSameDay}
                    onChange={setRemindSameDay}
                    label="El mismo día"
                    hint={
                      timeMode === 'timed'
                        ? '30 min antes de empezar'
                        : `Resumen a las ${hintAmPm(minutesFromTimeInput(sameDayTime) ?? DEFAULT_SAME_DAY_MIN)}`
                    }
                  />
                  {timeMode === 'none' && remindSameDay ? (
                    <div className="grid max-w-[12rem] gap-1 pl-1">
                      <span className="text-sm font-semibold text-bloomora-deep">Hora del aviso</span>
                      <Time12hPicker value={sameDayTime} onChange={setSameDayTime} minuteStep={1} />
                    </div>
                  ) : null}
                </>
              ) : null}
              <CheckRow checked={remindAfter} onChange={setRemindAfter} label="Un día después" hint="9:00 am, solo si no la marcaste como hecha" />
            </>
          )}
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
      {showTour ? <RutinaCreateTour onClose={() => setShowTour(false)} /> : null}
    </div>,
    document.body,
  )
}
