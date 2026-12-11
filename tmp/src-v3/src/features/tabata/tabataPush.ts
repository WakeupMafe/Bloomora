import type { TabataPhase } from '@/features/tabata/tabataTypes'
import type { PushItem } from '@/lib/push/bloomoraPush'

const WARN_BEFORE_SEC = 15
/** Avisar también en bloques de trabajo de 20 s, no solo en descansos de 30 s o más. */
const WARN_MIN_PHASE_SEC = 20
const TAG = 'bloomora-tabata'

function phaseName(p: TabataPhase): string {
  switch (p.kind) {
    case 'trabajo':
      return p.serie > 0 ? `Trabajo · serie ${p.serie}, intervalo ${p.intervalo}` : 'Trabajo'
    case 'descanso':
      return 'Descanso'
    case 'descanso_series':
      return 'Descanso entre series'
    case 'enfriamiento':
      return 'Enfriamiento'
    case 'preparacion':
      return 'Preparación'
    default:
      return 'Fin'
  }
}

function secLabel(sec: number): string {
  const n = Math.max(0, Math.round(sec))
  if (n < 60) return `${n} s`
  const m = Math.floor(n / 60)
  const r = n % 60
  return r > 0 ? `${m} min ${r} s` : `${m} min`
}

/**
 * Avisos desde la fase `fromIndex` (que termina en `currentPhaseEndsAt`) hasta el final.
 * Encadena igual que advancePhasesByElapsed: cada fase termina donde terminó la anterior + su duración.
 */
export function buildTabataPushItems(
  phases: TabataPhase[],
  fromIndex: number,
  currentPhaseEndsAt: number,
  tabataName: string,
): PushItem[] {
  const items: PushItem[] = []
  let endsAt = currentPhaseEndsAt
  for (let i = fromIndex; i < phases.length; i += 1) {
    const phase = phases[i]
    if (!phase || phase.kind === 'fin' || phase.durationSec <= 0) break
    if (i > fromIndex) endsAt += phase.durationSec * 1000

    const candidate = phases[i + 1]
    const next =
      candidate && candidate.kind !== 'fin' && candidate.durationSec > 0 ? candidate : null

    if (phase.durationSec >= WARN_MIN_PHASE_SEC) {
      items.push({
        sendAt: endsAt - WARN_BEFORE_SEC * 1000,
        title: `⏳ Quedan ${WARN_BEFORE_SEC} s de ${phaseName(phase)}`,
        body: next
          ? `Luego: ${phaseName(next)} (${secLabel(next.durationSec)})`
          : 'Último tramo, ya casi terminas',
        tag: TAG,
      })
    }

    if (next) {
      items.push({
        sendAt: endsAt,
        title: `▶️ ${phaseName(next)}`,
        body: tabataName ? `${secLabel(next.durationSec)} · ${tabataName}` : secLabel(next.durationSec),
        tag: TAG,
      })
    } else {
      items.push({
        sendAt: endsAt,
        title: '🎉 ¡Tabata terminado!',
        body: tabataName ? `Completaste ${tabataName}. ¡Buen trabajo!` : '¡Buen trabajo!',
        tag: TAG,
      })
      break
    }
  }
  return items
}
