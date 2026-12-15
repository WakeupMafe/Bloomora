import {
  createContext,
  useCallback,
  useContext,
  useEffect,
  useState,
  type ReactNode,
} from 'react'
import { useBloomoraPro, type ProFeatureKey } from '@/hooks/useBloomoraPro'

const MERCADO_PAGO_PRO_URL = 'https://mpago.li/25qWj7B'
const WHATSAPP_RECEIPT_URL =
  'https://wa.me/573046826991?text=' +
  encodeURIComponent(
    'Hola, acabo de realizar el pago de Bloomora Pro ($10.000 COP / mes). Aquí te envío mi comprobante para activar mi cuenta.',
  )

const FEATURE_COPY: Record<
  ProFeatureKey,
  {
    title: string
    headline: string
    description: string
    bullets: readonly string[]
  }
> = {
  flashcards: {
    title: 'Flashcards de Inglés',
    headline: 'Domina vocabulario nuevo en minutos al día',
    description:
      'Convierte tus ratos libres en sesiones ágiles de memoria activa con pronunciación y repaso inteligente.',
    bullets: [
      'Tarjetas interactivas con audio de pronunciación',
      'Repaso rápido en modo ventana flotante',
      'Exporta tus mazos a PDF cuando quieras',
    ],
  },
  tabata: {
    title: 'Tabata y Circuitos',
    headline: 'Entrena con intervalos guiados y sin distracciones',
    description:
      'Crea tus propias rutinas de alta intensidad, guarda tus circuitos favoritos y entrena con guía de voz.',
    bullets: [
      'Circuitos ilimitados con tiempos de trabajo y descanso',
      'Avisos de voz para no mirar la pantalla al entrenar',
      'Siempre a mano en tu espacio de herramientas',
    ],
  },
  goals: {
    title: 'Metas Ilimitadas',
    headline: 'Ya tienes 2 metas activas. Lleva tu constancia al siguiente nivel',
    description:
      'Con Bloomora Pro puedes seguir todos tus hábitos, proyectos y retos personales sin límites.',
    bullets: [
      'Crea todas las metas diarias, semanales o por objetivo que quieras',
      'Seguimiento visual mensual y tarjetas listas para compartir',
      'Recordatorios y rachas para cada hábito',
    ],
  },
  lists: {
    title: 'Listas Ilimitadas',
    headline: 'Alcanzaste el límite de 3 listas en el plan gratis',
    description:
      'Organiza mercado, viajes, lectura, pendientes y proyectos en todas las listas que necesites.',
    bullets: [
      'Listas ilimitadas con emojis, duplicado y exportación',
      'Pasa ítems directo a tu agenda de Hoy en un toque',
      'Mantén cada área de tu vida ordenada en un solo lugar',
    ],
  },
  notes: {
    title: 'Apuntes Ilimitados',
    headline: 'Tu primera nota es gratis; desbloquea tu cuaderno completo',
    description:
      'Guarda todas tus ideas, resúmenes de estudio y notas importantes con formato limpio listo para imprimir.',
    bullets: [
      'Apuntes ilimitados organizados por carpetas',
      'Editor enriquecido con vista limpia tipo hoja A4',
      'Duplicado rápido y papelera de recuperación',
    ],
  },
  routines: {
    title: 'Rutinas y Calendario Ilimitados',
    headline: 'Ya tienes 2 rutinas activas. Organiza toda tu semana sin límites',
    description:
      'Programa todas tus clases, pagos, entrenamientos y recordatorios recurrentes con avisos automáticos.',
    bullets: [
      'Rutinas y eventos recurrentes ilimitados',
      'Vista mensual de calendario con seguimiento diario',
      'Recordatorios el día antes, el mismo día y el día después',
    ],
  },
}

type ProPaywallContextValue = {
  openPaywall: (feature: ProFeatureKey) => void
  closePaywall: () => void
}

const ProPaywallContext = createContext<ProPaywallContextValue | null>(null)

export function useProPaywall(): ProPaywallContextValue {
  const ctx = useContext(ProPaywallContext)
  if (!ctx) {
    throw new Error('useProPaywall debe usarse dentro de ProPaywallProvider')
  }
  return ctx
}

export function ProPaywallProvider({ children }: { children: ReactNode }) {
  const { isAdmin, previewFree, setPreviewFree } = useBloomoraPro()
  const [feature, setFeature] = useState<ProFeatureKey | null>(null)

  const openPaywall = useCallback((next: ProFeatureKey) => {
    setFeature(next)
  }, [])

  const closePaywall = useCallback(() => {
    setFeature(null)
  }, [])

  useEffect(() => {
    if (!feature) return
    const onKey = (e: KeyboardEvent) => {
      if (e.key === 'Escape') closePaywall()
    }
    window.addEventListener('keydown', onKey)
    return () => window.removeEventListener('keydown', onKey)
  }, [feature, closePaywall])

  const copy = feature ? FEATURE_COPY[feature] : null

  return (
    <ProPaywallContext.Provider value={{ openPaywall, closePaywall }}>
      {children}
      {copy ? (
        <div
          className="fixed inset-0 z-[10090] flex items-end justify-center bg-bloomora-deep/45 p-0 backdrop-blur-[2px] sm:items-center sm:p-4"
          role="dialog"
          aria-modal="true"
          aria-labelledby="pro-paywall-title"
          onMouseDown={(e) => {
            if (e.target === e.currentTarget) closePaywall()
          }}
        >
          <div className="flex max-h-[min(92dvh,680px)] w-full max-w-md flex-col overflow-y-auto rounded-t-[1.75rem] bg-bloomora-white p-5 shadow-2xl sm:rounded-[1.75rem] sm:p-6">
            <div className="flex items-start justify-between gap-3">
              <div>
                <span className="inline-flex items-center gap-1.5 rounded-full bg-bloomora-lavender-50 px-3 py-1 text-xs font-bold uppercase tracking-wide text-bloomora-violet">
                  <svg
                    width="13"
                    height="13"
                    viewBox="0 0 24 24"
                    fill="none"
                    stroke="currentColor"
                    strokeWidth="2.4"
                    strokeLinecap="round"
                    strokeLinejoin="round"
                    aria-hidden
                  >
                    <rect x="3" y="11" width="18" height="11" rx="2" />
                    <path d="M7 11V7a5 5 0 0110 0v4" />
                  </svg>
                  Bloomora Pro · {copy.title}
                </span>
                <h2
                  id="pro-paywall-title"
                  className="mt-2.5 text-xl font-bold leading-snug text-bloomora-deep"
                >
                  {copy.headline}
                </h2>
              </div>
              <button
                type="button"
                onClick={closePaywall}
                aria-label="Cerrar"
                className="inline-flex size-10 shrink-0 items-center justify-center rounded-full text-lg font-bold text-bloomora-text-muted hover:bg-bloomora-mist"
              >
                ×
              </button>
            </div>

            <p className="mt-2 text-sm leading-relaxed text-bloomora-text-muted">
              {copy.description}
            </p>

            <ul className="mt-4 space-y-2.5 rounded-2xl bg-bloomora-lavender-50/70 p-4 text-sm font-medium text-bloomora-deep">
              {copy.bullets.map((item) => (
                <li key={item} className="flex items-start gap-2.5">
                  <span
                    className="mt-0.5 inline-flex size-5 shrink-0 items-center justify-center rounded-full bg-[color:var(--bloomora-btn-from)]/15 text-xs font-bold text-bloomora-rose-deep"
                    aria-hidden
                  >
                    ✓
                  </span>
                  <span>{item}</span>
                </li>
              ))}
            </ul>

            <p className="mt-3 text-center text-xs font-semibold text-bloomora-text-muted">
              Todo Bloomora Pro por $10.000 COP / mes · incluye Metas, Listas y Apuntes ilimitados + Tabata y Flashcards.
            </p>

            <div className="mt-5 flex flex-col gap-2.5">
              <a
                href={MERCADO_PAGO_PRO_URL}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex h-12 w-full items-center justify-center rounded-full bg-[linear-gradient(135deg,var(--bloomora-btn-from),var(--bloomora-btn-to))] px-5 text-sm font-bold text-[color:var(--bloomora-on-accent)] shadow-md transition hover:opacity-95"
              >
                Desbloquear Pro · $10.000 COP / mes
              </a>

              <div className="rounded-2xl border border-bloomora-line bg-bloomora-lavender-50/50 p-3 text-center">
                <p className="text-xs font-medium leading-relaxed text-bloomora-text-muted">
                  Cuando realices el pago, envíanos tu comprobante por WhatsApp
                  para habilitar tu nivel Pro a la menor brevedad.
                </p>
                <a
                  href={WHATSAPP_RECEIPT_URL}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="mt-2 inline-flex h-10 w-full items-center justify-center rounded-full border border-bloomora-line bg-bloomora-white px-4 text-xs font-bold text-bloomora-deep transition hover:bg-bloomora-mist"
                >
                  Enviar comprobante por WhatsApp
                </a>
              </div>

              <button
                type="button"
                onClick={closePaywall}
                className="inline-flex h-10 w-full items-center justify-center rounded-full text-xs font-bold text-bloomora-text-muted hover:bg-bloomora-mist"
              >
                Seguir en el plan gratis
              </button>
            </div>
          </div>
        </div>
      ) : null}

      {isAdmin ? (
        <button
          type="button"
          onClick={() => setPreviewFree(!previewFree)}
          className={
            previewFree
              ? 'fixed bottom-4 left-4 z-[10080] inline-flex items-center gap-2 rounded-full bg-amber-500 px-3.5 py-2 text-xs font-bold text-white shadow-lg transition hover:bg-amber-600'
              : 'fixed bottom-4 left-4 z-[10080] inline-flex items-center gap-2 rounded-full border border-bloomora-line bg-bloomora-white/95 px-3.5 py-2 text-xs font-bold text-bloomora-deep shadow-md backdrop-blur-sm transition hover:bg-bloomora-mist'
          }
        >
          {previewFree ? 'Viendo como gratis · Volver a Pro' : 'Probar vista gratis'}
        </button>
      ) : null}
    </ProPaywallContext.Provider>
  )
}
