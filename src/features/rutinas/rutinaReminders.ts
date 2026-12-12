import type { PushItem } from '@/lib/push/bloomoraPush'
import { occursOn } from '@/features/rutinas/rutinaRecurrence'
import type { RutinaOccurrenceRow, RutinaRow } from '@/types/rutinas'
import {
  addDaysToDateKey,
  addLocalDays,
  startOfLocalDay,
  toDateKeyLocal,
} from '@/utils/agendaTime'

const DAY_BEFORE_MIN = 19 * 60 // 7:00 PM
const SAME_DAY_NO_TIME_MIN = 7 * 60 // 7:00 AM
const DAY_AFTER_MIN = 9 * 60 // 9:00 AM
const INTRADAY_DEFAULT_START = 7 * 60
const INTRADAY_DEFAULT_END = 22 * 60

function midnightMs(dayKey: string): number {
  const [y, m, d] = dayKey.split('-').map(Number)
  return new Date(y, m - 1, d).getTime()
}

function isDone(
  rutinaId: number,
  dayKey: string,
  occurrences: Map<string, RutinaOccurrenceRow>,
): boolean {
  const occ = occurrences.get(`${rutinaId}|${dayKey}`)
  return occ?.status === 'done'
}

/**
 * Avisos de rutinas según remind_before / remind_same_day / remind_after
 * (y repeticiones intradía). Pensado para LocalNotifications nativas.
 */
export function buildRutinaPushItems(
  rutinas: RutinaRow[],
  occurrences: Map<string, RutinaOccurrenceRow>,
  now = new Date(),
  daysAhead = 7,
): PushItem[] {
  const items: PushItem[] = []
  const today = startOfLocalDay(now)
  const nowMs = now.getTime()

  for (let offset = 0; offset <= daysAhead; offset += 1) {
    const day = addLocalDays(today, offset)
    const dayKey = toDateKeyLocal(day)

    for (const r of rutinas) {
      if (!r.is_active || r.is_flexible) continue
      if (!occursOn(r, dayKey)) continue

      const label = r.emoji ? `${r.emoji} ${r.title}` : r.title
      const mid = midnightMs(dayKey)

      if (r.frequency === 'intraday') {
        if (!r.remind_same_day || !r.interval_min) continue
        const start = r.start_min ?? INTRADAY_DEFAULT_START
        const end = r.end_min ?? INTRADAY_DEFAULT_END
        for (let t = start; t <= end; t += r.interval_min) {
          const sendAt = mid + t * 60_000
          if (sendAt <= nowMs + 1000) continue
          items.push({
            sendAt,
            title: 'Bloomora · Rutina',
            body: `Toca: ${label}`,
            tag: `bloomora-rutina-${r.id}-intra-${dayKey}-${t}`,
            url: '/app/routines',
          })
        }
        continue
      }

      // Un día antes → 7:00 PM del día anterior
      if (r.remind_before) {
        const beforeKey = addDaysToDateKey(dayKey, -1)
        const sendAt = midnightMs(beforeKey) + DAY_BEFORE_MIN * 60_000
        if (sendAt > nowMs + 1000) {
          items.push({
            sendAt,
            title: 'Bloomora · Rutina mañana',
            body: `Mañana: ${label}`,
            tag: `bloomora-rutina-${r.id}-before-${dayKey}`,
            url: '/app/routines',
          })
        }
      }

      // Mismo día
      if (r.remind_same_day) {
        const minute =
          r.start_min != null ? Math.max(0, r.start_min - 30) : SAME_DAY_NO_TIME_MIN
        const sendAt = mid + minute * 60_000
        if (sendAt > nowMs + 1000) {
          items.push({
            sendAt,
            title: 'Bloomora · Rutina',
            body:
              r.start_min != null
                ? `En 30 min: ${label}`
                : `Hoy toca: ${label}`,
            tag: `bloomora-rutina-${r.id}-same-${dayKey}`,
            url: '/app/routines',
          })
        }
      }

      // Un día después → 9:00 AM, solo si no estaba hecha
      if (r.remind_after && !isDone(r.id, dayKey, occurrences)) {
        const afterKey = addDaysToDateKey(dayKey, 1)
        const sendAt = midnightMs(afterKey) + DAY_AFTER_MIN * 60_000
        if (sendAt > nowMs + 1000) {
          items.push({
            sendAt,
            title: 'Bloomora · Rutina pendiente',
            body: `Ayer no marcaste: ${label}`,
            tag: `bloomora-rutina-${r.id}-after-${dayKey}`,
            url: '/app/routines',
          })
        }
      }
    }
  }

  return items.sort((a, b) => a.sendAt - b.sendAt)
}
