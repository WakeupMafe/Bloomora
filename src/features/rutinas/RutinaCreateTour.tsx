import { useCallback, useEffect, useId, useLayoutEffect, useRef, useState } from 'react'
import { createPortal } from 'react-dom'
import { Button } from '@/components/ui/Button'
import { FieldIcon } from '@/features/rutinas/RutinaFormFields'
import { cn } from '@/utils/cn'

export const RUTINA_CREATE_TOUR_KEY = 'bloomora:rutinas-create-tour-v1'

export function isRutinaCreateTourSeen(): boolean {
  try {
    return window.localStorage.getItem(RUTINA_CREATE_TOUR_KEY) === '1'
  } catch {
    return false
  }
}

export function markRutinaCreateTourSeen(): void {
  try {
    window.localStorage.setItem(RUTINA_CREATE_TOUR_KEY, '1')
  } catch {
    /* ignore */
  }
}

type TourStep = {
  /** Valor de data-tour del bloque a resaltar; null = tarjeta centrada. */
  target: string | null
  title: string
  body: string
  exampleTitle: string
  exampleHint: string
}

const STEPS: TourStep[] = [
  {
    target: null,
    title: 'Crea algo que se repite',
    body: 'Las rutinas te recuerdan lo que haces cada día, cada semana o cada mes, para que no se te pase nada.',
    exampleTitle: 'Enviarle flores a mi madre',
    exampleHint: 'Cada mes · el día 15 · sin horario',
  },
  {
    target: 'activity',
    title: 'Dile qué quieres recordar',
    body: 'Escribe el nombre de la actividad. Si lo necesitas, agrega una nota.',
    exampleTitle: 'Enviarle flores a mi madre',
    exampleHint: 'Así se llamaría tu rutina',
  },
  {
    target: 'frequency',
    title: 'Elige cada cuánto te lo recuerdo',
    body: 'Diariamente, cada 15 días, cada mes, o los días que tú elijas (por ejemplo, solo lunes, miércoles y viernes).',
    exampleTitle: 'Cada mes',
    exampleHint: 'El día 15 de cada mes',
  },
  {
    target: 'range',
    title: 'Define en qué fechas',
    body: 'Elige una fecha de inicio y una de fin, o deja que se repita desde el inicio hasta que tú la desactives.',
    exampleTitle: 'Desde hoy hasta que lo desactive',
    exampleHint: 'Sin fecha de fin',
  },
  {
    target: 'time',
    title: '¿Con hora o sin hora?',
    body: 'Con horario te aviso a esa hora. Sin horario, solo te recuerdo ese día.',
    exampleTitle: 'Sin horario',
    exampleHint: 'Solo te lo recuerdo el día 15',
  },
]

const SCRIM = 'rgba(8, 6, 18, 0.62)'
const PAD = 8
const GAP = 13
const EDGE = 13

type Box = { top: number; left: number; width: number; height: number }

type RutinaCreateTourProps = {
  /** Se llama al terminar, saltar o cerrar. La bandera "visto" ya quedó guardada. */
  onClose: () => void
}

export function RutinaCreateTour({ onClose }: RutinaCreateTourProps) {
  const titleId = useId()
  const [step, setStep] = useState(0)
  const [spot, setSpot] = useState<Box | null>(null)
  const [pos, setPos] = useState({ top: EDGE, left: EDGE })
  const cardRef = useRef<HTMLDivElement>(null)
  const nextRef = useRef<HTMLButtonElement>(null)

  const current = STEPS[step]
  const last = step === STEPS.length - 1

  const finish = useCallback(() => {
    markRutinaCreateTourSeen()
    onClose()
  }, [onClose])

  const measure = useCallback(() => {
    const el = current.target
      ? document.querySelector<HTMLElement>(`[data-tour="${current.target}"]`)
      : null
    const r = el ? el.getBoundingClientRect() : null
    const vw = window.innerWidth
    const vh = window.innerHeight
    const cw = cardRef.current?.offsetWidth ?? 0
    const ch = cardRef.current?.offsetHeight ?? 0

    let top: number
    let left: number
    if (r) {
      setSpot({
        top: r.top - PAD,
        left: r.left - PAD,
        width: r.width + PAD * 2,
        height: r.height + PAD * 2,
      })
      const below = vh - (r.bottom + PAD) - GAP
      const above = r.top - PAD - GAP
      top = below >= ch || below >= above ? r.bottom + PAD + GAP : r.top - PAD - GAP - ch
      left = r.left + r.width / 2 - cw / 2
    } else {
      setSpot(null)
      top = (vh - ch) / 2
      left = (vw - cw) / 2
    }
    setPos({
      top: Math.min(Math.max(top, EDGE), Math.max(EDGE, vh - ch - EDGE)),
      left: Math.min(Math.max(left, EDGE), Math.max(EDGE, vw - cw - EDGE)),
    })
  }, [current])

  useLayoutEffect(() => {
    if (current.target) {
      document
        .querySelector<HTMLElement>(`[data-tour="${current.target}"]`)
        ?.scrollIntoView({ block: 'center' })
    }
    measure()
    nextRef.current?.focus()
  }, [current, measure])

  useEffect(() => {
    const onChange = () => measure()
    const onKey = (e: KeyboardEvent) => {
      if (e.key === 'Escape') finish()
    }
    window.addEventListener('resize', onChange)
    window.addEventListener('scroll', onChange, true)
    window.addEventListener('keydown', onKey)
    return () => {
      window.removeEventListener('resize', onChange)
      window.removeEventListener('scroll', onChange, true)
      window.removeEventListener('keydown', onKey)
    }
  }, [measure, finish])

  if (typeof document === 'undefined') return null

  return createPortal(
    <div
      role="dialog"
      aria-modal="true"
      aria-labelledby={titleId}
      className="fixed inset-0 z-[10090]"
    >
      <div className="absolute inset-0" aria-hidden="true" />
      {spot ? (
        <div
          aria-hidden="true"
          className="pointer-events-none fixed rounded-2xl"
          style={{
            top: spot.top,
            left: spot.left,
            width: spot.width,
            height: spot.height,
            boxShadow: `0 0 0 3px var(--bloomora-accent-bg), 0 0 0 8px color-mix(in srgb, var(--bloomora-accent-bg) 30%, transparent), 0 0 0 200vmax ${SCRIM}`,
          }}
        />
      ) : (
        <div aria-hidden="true" className="absolute inset-0" style={{ background: SCRIM }} />
      )}

      <div
        ref={cardRef}
        className="fixed grid w-[min(24rem,calc(100vw-26px))] gap-[13px] rounded-3xl border border-[color:var(--bloomora-border-strong)] bg-[color:var(--bloomora-surface-1)] p-[21px] text-[color:var(--bloomora-text)] shadow-2xl"
        style={{ top: pos.top, left: pos.left }}
      >
        <div className="flex items-center justify-between gap-2">
          <span className="inline-flex items-center gap-2 text-xs font-bold uppercase tracking-wide text-[color:var(--bloomora-accent)]">
            <FieldIcon name="spark" className="size-4" />
            Paso {step + 1} de {STEPS.length}
          </span>
          <button
            type="button"
            aria-label="Cerrar tutorial"
            onClick={finish}
            className="grid size-8 place-items-center rounded-full text-[color:var(--bloomora-text-muted)] transition hover:bg-[color:var(--bloomora-surface-3)]"
          >
            <FieldIcon name="x" className="size-4" />
          </button>
        </div>

        <h3
          id={titleId}
          className="text-[1.125rem] font-bold leading-snug text-[color:var(--bloomora-text)]"
        >
          {current.title}
        </h3>
        <p aria-live="polite" className="text-sm font-medium leading-relaxed">
          {current.body}
        </p>

        <div className="flex items-center gap-[13px] rounded-2xl border border-dashed border-[color:var(--bloomora-border-strong)] bg-[color:var(--bloomora-surface-3)] p-[13px]">
          <span className="grid size-9 shrink-0 place-items-center rounded-xl bg-[color:var(--bloomora-surface-1)] text-[color:var(--bloomora-accent)]">
            <FieldIcon name="flower" />
          </span>
          <span className="min-w-0">
            <span className="block text-sm font-bold text-[color:var(--bloomora-text)]">
              {current.exampleTitle}
            </span>
            <span className="block text-xs font-semibold text-[color:var(--bloomora-text-muted)]">
              {current.exampleHint}
            </span>
          </span>
        </div>

        <div className="flex flex-wrap items-center justify-between gap-2">
          {last ? (
            <span aria-hidden="true" />
          ) : (
            <Button type="button" variant="ghost" size="sm" onClick={finish}>
              Saltar
            </Button>
          )}
          <div className="flex items-center gap-1.5" aria-hidden="true">
            {STEPS.map((s, i) => (
              <span
                key={s.title}
                className={cn(
                  'h-2 rounded-full',
                  i === step
                    ? 'w-[21px] bg-[color:var(--bloomora-accent-bg)]'
                    : 'w-2 bg-[color:var(--bloomora-border-strong)]',
                )}
              />
            ))}
          </div>
          <Button
            ref={nextRef}
            type="button"
            size="sm"
            onClick={() => (last ? finish() : setStep((s) => s + 1))}
          >
            {last ? 'Entendido' : 'Siguiente'}
          </Button>
        </div>
      </div>
    </div>,
    document.body,
  )
}
