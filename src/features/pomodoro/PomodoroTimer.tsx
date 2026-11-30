import { useId, useMemo, useState } from 'react'
import { Button } from '@/components/ui/Button'
import { bloomoraInputClass } from '@/components/ui/formControls'
import {
  phaseDurationMs,
  phaseEmoji,
  phaseLabel,
  type PomodoroPhase,
} from '@/features/pomodoro/pomodoroSettings'
import {
  usePomodoroTimer,
  type PomodoroTimerController,
} from '@/hooks/usePomodoroTimer'
import { useMediaQuery } from '@/hooks/useMediaQuery'
import { requestPomodoroNotificationPermission } from '@/utils/pomodoroAlarmSound'
import { cn } from '@/utils/cn'

function formatTime(ms: number): string {
  const totalSec = Math.max(0, Math.ceil(ms / 1000))
  const m = Math.floor(totalSec / 60)
  const s = totalSec % 60
  return `${String(m).padStart(2, '0')}:${String(s).padStart(2, '0')}`
}

function clampField(
  raw: string,
  min: number,
  max: number,
  fallback: number,
): number {
  if (raw.trim() === '') return fallback
  const n = Math.round(Number(raw))
  if (!Number.isFinite(n)) return fallback
  return Math.min(max, Math.max(min, n))
}

type PomodoroMinutesFieldProps = {
  label: string
  value: number
  min: number
  max: number
  disabled?: boolean
  onCommit: (value: number) => void
}

/** Campo numérico con borrador local: se puede borrar y reescribir; guarda al salir o con Enter. */
function PomodoroMinutesField({
  label,
  value,
  min,
  max,
  disabled,
  onCommit,
}: PomodoroMinutesFieldProps) {
  const [draft, setDraft] = useState(String(value))
  const [syncedValue, setSyncedValue] = useState(value)

  if (value !== syncedValue) {
    setSyncedValue(value)
    setDraft(String(value))
  }

  const commit = () => {
    const next = clampField(draft, min, max, value)
    setDraft(String(next))
    if (next !== value) onCommit(next)
  }

  return (
    <label className="block rounded-2xl bg-white/85 px-3 pb-2 pt-2.5 text-[0.7rem] font-bold uppercase tracking-wide text-bloomora-text-muted ring-1 ring-bloomora-line">
      {label}
      <input
        type="number"
        inputMode="numeric"
        min={min}
        max={max}
        value={draft}
        disabled={disabled}
        onChange={(e) => setDraft(e.target.value)}
        onBlur={commit}
        onKeyDown={(e) => {
          if (e.key === 'Enter') {
            e.preventDefault()
            e.currentTarget.blur()
          }
        }}
        className={cn(bloomoraInputClass, 'mt-1 !min-h-10 rounded-xl border-transparent bg-bloomora-snow px-3 py-2 text-lg tabular-nums normal-case tracking-normal')}
      />
    </label>
  )
}

const PHASES: PomodoroPhase[] = ['focus', 'shortBreak', 'longBreak']

type PomodoroTimerProps = {
  className?: string
  compact?: boolean
}

export function PomodoroTimer({ className, compact }: PomodoroTimerProps) {
  const controller = usePomodoroTimer()
  return (
    <PomodoroTimerView
      controller={controller}
      className={className}
      compact={compact}
    />
  )
}

export function PomodoroTimerView({
  controller,
  className,
  compact,
}: PomodoroTimerProps & { controller: PomodoroTimerController }) {
  const {
    phase,
    status,
    remainingMs,
    progress,
    settings,
    completedFocusSessions,
    updateSettings,
    start,
    pause,
    reset,
    stopAlarm,
    selectPhase,
    skipToNext,
  } = controller

  const [showSettings, setShowSettings] = useState(false)
  const isDesktop = useMediaQuery('(min-width: 1024px)')
  const gradientId = useId()

  const timeLabel = useMemo(() => formatTime(remainingMs), [remainingMs])
  const ringSize = 300
  const stroke = 14
  const radius = (ringSize - stroke) / 2
  const circumference = 2 * Math.PI * radius
  const dashOffset = circumference * (1 - progress)

  const isRunning = status === 'running'
  const isAlarm = status === 'alarm'
  const canChangePhase = status === 'idle' || status === 'paused'
  const cycleDone =
    completedFocusSessions % settings.longBreakEvery ||
    (completedFocusSessions > 0 && phase === 'longBreak'
      ? settings.longBreakEvery
      : 0)
  const ringColors = isAlarm
    ? ['#f9a8c0', '#f472a0']
    : phase === 'focus'
      ? ['#b8a6f0', '#f080a0']
      : ['#9bcfe9', '#b8a8e8']

  return (
    <div
      className={cn(
        'grid w-full gap-10 min-[1024px]:grid-cols-[minmax(0,1.3fr)_minmax(0,1fr)] min-[1024px]:items-center min-[1024px]:gap-16',
        compact &&
          'min-[1024px]:h-full min-[1024px]:min-h-0 min-[1024px]:grid-rows-[minmax(0,1fr)] min-[1024px]:items-stretch min-[1024px]:gap-8 min-[1024px]:overflow-hidden',
        className,
      )}
    >
      <div
        className={cn(
          'flex w-full flex-col items-center',
          compact && 'min-[1024px]:h-full min-[1024px]:min-h-0 min-[1024px]:justify-center',
          isAlarm && 'animate-[pulse_1.2s_ease-in-out_infinite]',
        )}
      >
        <div className="flex w-full max-w-md shrink-0 gap-1 rounded-full bg-bloomora-lavender-50 p-1">
          {PHASES.map((p) => (
            <button
              key={p}
              type="button"
              disabled={!canChangePhase}
              onClick={() => selectPhase(p)}
              className={cn(
                'flex-1 rounded-full px-2 py-2.5 text-xs font-bold leading-tight transition sm:text-sm',
                phase === p
                  ? 'bg-white text-bloomora-deep shadow-[0_6px_16px_-8px_rgba(124,107,181,0.55)]'
                  : 'text-bloomora-text-muted hover:text-bloomora-deep',
                !canChangePhase && 'cursor-not-allowed opacity-60',
              )}
            >
              <span aria-hidden>{phaseEmoji(p)}</span> {phaseLabel(p)}
            </button>
          ))}
        </div>

        <div
          className={cn(
            'mt-8 flex w-full items-center justify-center',
            compact &&
              'min-[1024px]:mt-3 min-[1024px]:min-h-0 min-[1024px]:flex-1',
          )}
        >
          <div
            className={cn(
              'relative aspect-square',
              compact
                ? 'w-[min(76vw,38dvh,300px)] min-[1024px]:h-full min-[1024px]:max-h-[380px] min-[1024px]:w-auto min-[1024px]:max-w-full'
                : 'w-[min(78vw,300px)] min-[1024px]:w-[min(400px,50dvh)]',
            )}
          >
          <div className="absolute inset-[9%] rounded-full bg-white/70 shadow-[0_24px_60px_-30px_rgba(124,107,181,0.55)]" />
          <svg
            width="100%"
            height="100%"
            viewBox={`0 0 ${ringSize} ${ringSize}`}
            className="relative -rotate-90"
            aria-hidden
          >
            <defs>
              <linearGradient id={gradientId} x1="0" y1="0" x2="1" y2="1">
                <stop offset="0%" stopColor={ringColors[0]} />
                <stop offset="100%" stopColor={ringColors[1]} />
              </linearGradient>
            </defs>
            <circle
              cx={ringSize / 2}
              cy={ringSize / 2}
              r={radius}
              fill="none"
              stroke="#ece8f7"
              strokeWidth={stroke}
            />
            <circle
              cx={ringSize / 2}
              cy={ringSize / 2}
              r={radius}
              fill="none"
              stroke={`url(#${gradientId})`}
              strokeWidth={stroke}
              strokeLinecap="round"
              strokeDasharray={circumference}
              strokeDashoffset={dashOffset}
              className="transition-[stroke-dashoffset] duration-300"
            />
          </svg>
          <div className="absolute inset-0 flex flex-col items-center justify-center text-center">
            <span className="text-3xl min-[1024px]:text-4xl" aria-hidden>
              {isAlarm ? '🔔' : phaseEmoji(phase)}
            </span>
            <p
              className={cn(
                'mt-1 font-[Poppins] text-[clamp(3rem,2.2rem+3vw,4.5rem)] font-semibold leading-none tabular-nums tracking-tight',
                isAlarm ? 'text-rose-500' : 'text-bloomora-deep',
              )}
            >
              {timeLabel}
            </p>
            <span
              className={cn(
                'mt-3 rounded-full px-3 py-1 text-xs font-bold',
                isAlarm
                  ? 'bg-rose-100 text-rose-600'
                  : isRunning
                    ? 'bg-bloomora-blush text-bloomora-rose-deep'
                    : 'bg-bloomora-lavender-50 text-bloomora-violet',
              )}
            >
              {isAlarm
                ? '¡Tiempo!'
                : isRunning
                  ? 'En curso…'
                  : status === 'paused'
                    ? 'Pausado'
                    : phaseLabel(phase)}
            </span>
          </div>
          </div>
        </div>

        {isAlarm ? (
          <div className="mt-8 w-full max-w-sm space-y-3 text-center">
            <p className="text-sm font-semibold text-rose-600">
              La alarma sigue sonando. Deténla para continuar.
            </p>
            <Button
              type="button"
              variant="primary"
              size="lg"
              fullWidth
              className="rounded-full bg-gradient-to-r from-rose-400 to-pink-400"
              onClick={stopAlarm}
            >
              Detener alarma
            </Button>
          </div>
        ) : (
          <div className={cn('mt-8 flex shrink-0 items-center justify-center gap-4', compact && 'min-[1024px]:mt-3')}>
            <button
              type="button"
              onClick={reset}
              disabled={
                status === 'idle' &&
                remainingMs >= phaseDurationMs(phase, settings) - 500
              }
              aria-label="Reiniciar"
              title="Reiniciar"
              className="flex size-12 items-center justify-center rounded-full bg-white text-bloomora-violet ring-1 ring-bloomora-line transition hover:bg-bloomora-lavender-50 disabled:opacity-40"
            >
              <svg viewBox="0 0 24 24" className="size-5" fill="none" stroke="currentColor" strokeWidth="2.4" strokeLinecap="round" strokeLinejoin="round" aria-hidden>
                <path d="M3 12a9 9 0 1 0 3-6.7" />
                <path d="M3 4v5h5" />
              </svg>
            </button>
            <Button
              type="button"
              variant="primary"
              size="lg"
              className="min-w-[11rem] rounded-full !min-h-14 text-base"
              onClick={() => (isRunning ? pause() : void start())}
            >
              {isRunning ? 'Pausar' : status === 'paused' ? 'Reanudar' : 'Iniciar'}
            </Button>
            <button
              type="button"
              onClick={skipToNext}
              disabled={!(isRunning || status === 'paused')}
              aria-label="Saltar a la siguiente fase"
              title="Saltar"
              className="flex size-12 items-center justify-center rounded-full bg-white text-bloomora-violet ring-1 ring-bloomora-line transition hover:bg-bloomora-lavender-50 disabled:opacity-40"
            >
              <svg viewBox="0 0 24 24" className="size-5" fill="currentColor" aria-hidden>
                <path d="M5 5.5v13a1 1 0 0 0 1.5.86l10-6.5a1 1 0 0 0 0-1.72l-10-6.5A1 1 0 0 0 5 5.5Z" />
                <rect x="17.5" y="5" width="2.5" height="14" rx="1.25" />
              </svg>
            </button>
          </div>
        )}

        <div className={cn('mt-7 flex shrink-0 flex-col items-center gap-2', compact && 'min-[1024px]:mt-3')}>
          <div
            className="flex items-center gap-2"
            role="img"
            aria-label={`${cycleDone} de ${settings.longBreakEvery} pomodoros antes del descanso largo`}
          >
            {Array.from({ length: settings.longBreakEvery }, (_, i) => (
              <span
                key={i}
                className={cn(
                  'size-3 rounded-full transition-colors',
                  i < cycleDone
                    ? 'bg-gradient-to-br from-bloomora-lilac to-bloomora-rose-deep'
                    : 'bg-bloomora-lavender-100',
                )}
              />
            ))}
          </div>
          <p className="text-xs text-bloomora-text-muted">
            Pomodoros de hoy:{' '}
            <span className="font-bold text-bloomora-violet">
              {completedFocusSessions}
            </span>
          </p>
        </div>
      </div>

      <div
        className={cn(
          'w-full',
          compact && 'min-[1024px]:flex min-[1024px]:min-h-0 min-[1024px]:items-center min-[1024px]:overflow-hidden',
        )}
      >
        <button
          type="button"
          onClick={() => setShowSettings((v) => !v)}
          aria-expanded={showSettings}
          className="mx-auto flex items-center gap-2 rounded-full bg-white px-5 py-2.5 text-sm font-bold text-bloomora-violet ring-1 ring-bloomora-line min-[1024px]:hidden"
        >
          <span aria-hidden>⚙️</span>
          {showSettings ? 'Ocultar ajustes' : 'Ajustes del temporizador'}
        </button>

        {showSettings || isDesktop ? (
          <div className={cn('mt-5 space-y-4 min-[1024px]:mt-0', compact && 'min-[1024px]:space-y-3')}>
            <div className="hidden min-[1024px]:block">
              <h2 className="text-lg font-bold text-bloomora-deep">
                Ajustes del temporizador
              </h2>
              <p className="mt-1 text-sm text-bloomora-text-muted">
                Ajusta tus bloques a tu ritmo de estudio.
              </p>
            </div>
            <div className="grid grid-cols-2 gap-3">
              <PomodoroMinutesField
                label="Enfoque (min)"
                value={settings.focusMin}
                min={1}
                max={120}
                disabled={!canChangePhase}
                onCommit={(v) => updateSettings({ focusMin: v })}
              />
              <PomodoroMinutesField
                label="Desc. corto"
                value={settings.shortBreakMin}
                min={1}
                max={60}
                disabled={!canChangePhase}
                onCommit={(v) => updateSettings({ shortBreakMin: v })}
              />
              <PomodoroMinutesField
                label="Desc. largo"
                value={settings.longBreakMin}
                min={1}
                max={60}
                disabled={!canChangePhase}
                onCommit={(v) => updateSettings({ longBreakMin: v })}
              />
              <PomodoroMinutesField
                label="Desc. largo cada"
                value={settings.longBreakEvery}
                min={2}
                max={10}
                disabled={!canChangePhase}
                onCommit={(v) => updateSettings({ longBreakEvery: v })}
              />
            </div>
            {(
              [
                ['autoStartBreaks', 'Iniciar descanso al terminar enfoque'],
                ['autoStartFocus', 'Iniciar enfoque al terminar descanso'],
              ] as const
            ).map(([key, text]) => (
              <label
                key={key}
                className="flex cursor-pointer items-center justify-between gap-3 rounded-2xl bg-white/85 px-4 py-3 text-sm font-semibold text-bloomora-deep ring-1 ring-bloomora-line"
              >
                <span>{text}</span>
                <input
                  type="checkbox"
                  checked={settings[key]}
                  disabled={!canChangePhase}
                  onChange={(e) =>
                    updateSettings(
                      key === 'autoStartBreaks'
                        ? { autoStartBreaks: e.target.checked }
                        : { autoStartFocus: e.target.checked },
                    )
                  }
                  className="peer sr-only"
                />
                <span
                  aria-hidden
                  className="relative h-6 w-11 shrink-0 rounded-full bg-bloomora-lavender-100 transition after:absolute after:left-0.5 after:top-0.5 after:size-5 after:rounded-full after:bg-white after:shadow after:transition peer-checked:bg-bloomora-violet peer-checked:after:translate-x-5"
                />
              </label>
            ))}
            <button
              type="button"
              onClick={() => void requestPomodoroNotificationPermission()}
              className="flex w-full items-center justify-center gap-2 rounded-2xl bg-bloomora-blush px-4 py-3 text-sm font-bold text-bloomora-rose-deep transition hover:brightness-[0.98]"
            >
              <span aria-hidden>🔔</span> Activar notificaciones del navegador
            </button>
            <p className="text-center text-[0.7rem] leading-relaxed text-bloomora-text-muted min-[1024px]:text-left">
              La alarma usa tu sonido personalizado y sigue sonando en otra
              pestaña si ya iniciaste el temporizador desde esta página.
            </p>
          </div>
        ) : null}
      </div>
    </div>
  )
}
