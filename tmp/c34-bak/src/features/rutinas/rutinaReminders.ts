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
/** Default si same_day_min es null (Sin horario). */
export const SAME_DAY_NO_TIME_MIN = 7 * 60 // 7:00 AM
const DAY_AFTER_MIN = 9 * 60 // 9:00 AM
const INTRADAY_DEFAULT_START = 7 * 60
const INTRADAY_DEFAULT_END = 22 * 60

function midnightMs(dayKey: string): number {
  const [y, m, d] = dayKey.split('-').map(Number)
  return new Date(y, m - 1, d).getTime()
}

function isClosed(
  rutinaId: number,
  dayKey: string,
  occurrences: Map<string, RutinaOccurrenceRow>,
): boolean {
  const occ = occurrences.get(`${rutinaId}|${dayKey}`)
  return occ?.status === 'done' || occ?.status === 'skipped'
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
 * (y repeticiones intradía / modo alarma). Pensado para LocalNotifications nativas.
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
            title: '¡Recuerda!',
            body: `Mañana toca: ${label}`,
            tag: `bloomora-rutina-${r.id}-before-${dayKey}`,
            url: '/app/routines',
          })
        }
      }

      // Modo Alarma → un solo aviso a alarm_min (AlarmManager nativo / modal web).
      if (r.alarm_min != null) {
        if (!isClosed(r.id, dayKey, occurrences)) {
          const sendAt = mid + r.alarm_min * 60_000
          if (sendAt > nowMs + 1000) {
            items.push({
              sendAt,
              title: '¡Recuerda!',
              body: `Alarma: ${label}`,
              tag: `bloomora-rutina-${r.id}-alarm-${dayKey}`,
              url: '/app/routines',
              kind: 'rutina-alarm',
            })
          }
        }
      } else if (r.remind_same_day) {
        // Mismo día → hora de inicio, o same_day_min / 7:00 am sin horario.
        const minute =
          r.start_min != null ? r.start_min : (r.same_day_min ?? SAME_DAY_NO_TIME_MIN)
        const sendAt = mid + minute * 60_000
        if (sendAt > nowMs + 1000) {
          items.push({
            sendAt,
            title: '¡Recuerda!',
            body: `Toca tu rutina: ${label}`,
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
