import { useEffect } from 'react'
import bunnyWavePng from '@/assets/bloomy/bunny_wave_512.png'
import { formatMinutes12h, minutesSinceMidnightLocal } from '@/utils/agendaTime'

export type BloomyAlarmAction = {
  label: string
  onClick: () => void
  variant?: 'primary' | 'secondary' | 'muted'
}

type BloomyAlarmModalProps = {
  title: string
  subtitle: string
  detail: string
  clockNow?: Date
  actions: BloomyAlarmAction[]
}

const btnBase =
  'inline-flex min-h-12 w-full items-center justify-center rounded-pill px-4 text-base font-bold transition focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[color:var(--bloomora-focus)]'

function actionClass(variant: BloomyAlarmAction['variant']): string {
  if (variant === 'primary') {
    return `${btnBase} bg-[color:var(--bloomora-accent-bg)] text-[color:var(--bloomora-accent-on)] shadow-[0_4px_12px_rgba(232,155,184,0.35)] hover:brightness-105`
  }
  if (variant === 'muted') {
    return `${btnBase} border-2 border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-3)] text-[color:var(--bloomora-text-muted)] hover:bg-bloomora-white`
  }
  return `${btnBase} border-2 border-[color:var(--bloomora-border)] bg-bloomora-white text-bloomora-deep hover:bg-[color:var(--bloomora-surface-3)]`
}

/** Modal de alarma con Bloomy (metas, agenda, rutinas). */
export function BloomyAlarmModal({
  title,
  subtitle,
  detail,
  clockNow = new Date(),
  actions,
}: BloomyAlarmModalProps) {
  const clockLabel = formatMinutes12h(minutesSinceMidnightLocal(clockNow))

  // Mantener pantalla encendida mientras suena la alarma.
  useEffect(() => {
    let lock: WakeLockSentinel | null = null
    const request = async () => {
      try {
        lock = (await navigator.wakeLock?.request('screen')) ?? null
      } catch {
        /* no soportado / denegado */
      }
    }
    void request()
    const onVis = () => {
      if (document.visibilityState === 'visible') void request()
    }
    document.addEventListener('visibilitychange', onVis)
    return () => {
      document.removeEventListener('visibilitychange', onVis)
      void lock?.release()
    }
  }, [])

  return (
    <div className="fixed inset-0 z-[9999] grid place-items-center bg-[color:var(--bloomora-overlay)] p-4">
      <div
        role="alertdialog"
        aria-modal="true"
        aria-labelledby="bloomy-alarm-title"
        className="w-[min(100%-2rem,24rem)] rounded-[28px] border border-[color:var(--bloomora-border)] bg-bloomora-white px-5 pb-5 pt-6 text-center text-bloomora-deep shadow-[var(--bloomora-card-shadow)]"
      >
        <p className="text-[clamp(2.25rem,8vw,3.25rem)] font-extrabold tabular-nums leading-none tracking-tight">
          {clockLabel}
        </p>

        <div className="relative mx-auto mt-4 grid size-32 place-items-center">
          <span className="bloomy-alarm-pulse absolute inset-1 rounded-full bg-[color:var(--bloomora-accent)]/20" />
          <img
            src={bunnyWavePng}
            alt=""
            width={112}
            height={112}
            className="bloomy-alarm-bunny relative size-28 object-contain"
          />
        </div>

        <h2
          id="bloomy-alarm-title"
          className="mt-3 text-2xl font-extrabold tracking-tight"
        >
          {title}
        </h2>
        <p className="mt-1 text-sm font-medium text-[color:var(--bloomora-text-muted)]">
          {subtitle}
        </p>
        <p className="mt-1 text-lg font-bold leading-snug">{detail}</p>

        <div className="mt-5 grid gap-2.5">
          {actions.map((action) => (
            <button
              key={action.label}
              type="button"
              onClick={action.onClick}
              className={actionClass(action.variant ?? 'secondary')}
            >
              {action.label}
            </button>
          ))}
        </div>
      </div>

      <style>{`
        @keyframes bloomy-alarm-bunny {
          0%, 100% { transform: translateY(0) rotate(0deg); }
          18% { transform: translateY(-7px) rotate(-8deg); }
          36% { transform: translateY(0) rotate(7deg); }
          54% { transform: translateY(-5px) rotate(-5deg); }
          72% { transform: translateY(0) rotate(3deg); }
        }
        @keyframes bloomy-alarm-pulse {
          0%, 100% { transform: scale(0.9); opacity: 0.55; }
          50% { transform: scale(1.08); opacity: 0.18; }
        }
        .bloomy-alarm-bunny {
          transform-origin: 50% 85%;
          animation: bloomy-alarm-bunny 1.6s ease-in-out infinite;
        }
        .bloomy-alarm-pulse {
          animation: bloomy-alarm-pulse 1.6s ease-in-out infinite;
        }
      `}</style>
    </div>
  )
}
