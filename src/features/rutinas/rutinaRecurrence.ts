import type {
  RutinaDayItem,
  RutinaOccurrenceRow,
  RutinaRow,
} from '@/types/rutinas'
import { addDaysToDateKey, formatMinutes12h } from '@/utils/agendaTime'

export const WEEKDAY_SHORT = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'] as const

function keyParts(key: string) {
  const [y, m, d] = key.split('-').map(Number)
  return { y, m, d }
}

/** 1 = lunes … 7 = domingo */
export function isoWeekday(key: string): number {
  const { y, m, d } = keyParts(key)
  const js = new Date(y, m - 1, d).getDay()
  return js === 0 ? 7 : js
}

export function mondayOf(key: string): string {
  return addDaysToDateKey(key, 1 - isoWeekday(key))
}

export function firstOfMonth(key: string): string {
  return `${key.slice(0, 7)}-01`
}

export function daysInMonth(y: number, m: number): number {
  return new Date(y, m, 0).getDate()
}

export function diffDays(from: string, to: string): number {
  const a = keyParts(from)
  const b = keyParts(to)
  return Math.round(
    (Date.UTC(b.y, b.m - 1, b.d) - Date.UTC(a.y, a.m - 1, a.d)) / 86_400_000,
  )
}

export function isInRange(r: RutinaRow, key: string): boolean {
  return r.is_active && key >= r.starts_on && (r.ends_on == null || key <= r.ends_on)
}

/** Misma regla que `public.rutinas_occurs_on` (solo rutinas con día fijo). */
export function occursOn(r: RutinaRow, key: string): boolean {
  if (r.is_flexible || !isInRange(r, key)) return false
  if (r.frequency === 'intraday') return true
  const wd = isoWeekday(key)
  // weekdays vacío = todos los días (misma idea que recordatorios de metas).
  if (r.frequency === 'weekly') {
    if (r.weekdays.length === 0) return true
    return r.weekdays.includes(wd)
  }
  if (r.frequency === 'biweekly') {
    if (r.weekdays.length === 0) return true
    if (!r.weekdays.includes(wd)) return false
    const weeks = diffDays(mondayOf(r.starts_on), mondayOf(key)) / 7
    return weeks % 2 === 0
  }
  if (r.month_day == null) return false
  const { y, m, d } = keyParts(key)
  return d === Math.min(r.month_day, daysInMonth(y, m))
}

/** Clave de la ocurrencia: el día exacto, o el periodo (semana/mes) en flexibles. */
export function periodKey(r: RutinaRow, key: string): string {
  if (!r.is_flexible) return key
  return r.frequency === 'monthly' ? firstOfMonth(key) : mondayOf(key)
}

export function occurrenceMapKey(activityId: number, date: string): string {
  return `${activityId}|${date}`
}

export function indexOccurrences(
  rows: RutinaOccurrenceRow[],
): Map<string, RutinaOccurrenceRow> {
  const map = new Map<string, RutinaOccurrenceRow>()
  for (const o of rows) map.set(occurrenceMapKey(o.activity_id, o.occurrence_date), o)
  return map
}

function sortItems(a: RutinaDayItem, b: RutinaDayItem): number {
  const sa = a.rutina.start_min ?? 9999
  const sb = b.rutina.start_min ?? 9999
  if (sa !== sb) return sa - sb
  return a.rutina.title.localeCompare(b.rutina.title, 'es')
}

export function itemsForDay(
  rutinas: RutinaRow[],
  occurrences: Map<string, RutinaOccurrenceRow>,
  key: string,
  opts?: { includeFlexible?: boolean },
): RutinaDayItem[] {
  const out: RutinaDayItem[] = []
  for (const r of rutinas) {
    if (occursOn(r, key)) {
      out.push({
        rutina: r,
        occurrenceDate: key,
        occurrence: occurrences.get(occurrenceMapKey(r.id, key)) ?? null,
        flexible: false,
      })
    } else if (opts?.includeFlexible && r.is_flexible && isInRange(r, key)) {
      const p = periodKey(r, key)
      out.push({
        rutina: r,
        occurrenceDate: p,
        occurrence: occurrences.get(occurrenceMapKey(r.id, p)) ?? null,
        flexible: true,
      })
    }
  }
  return out.sort(sortItems)
}

export function formatTimeRange(r: RutinaRow): string | null {
  if (r.alarm_min != null) return formatMinutes12h(r.alarm_min)
  if (r.start_min == null || r.end_min == null) return null
  return `${formatMinutes12h(r.start_min)} – ${formatMinutes12h(r.end_min)}`
}

export function describeInterval(intervalMin: number | null): string {
  switch (intervalMin) {
    case 30:
      return 'Cada 30 minutos'
    case 120:
      return 'Cada 2 horas'
    case 240:
      return 'Cada 4 horas'
    case 480:
      return 'Cada 8 horas'
    default:
      return 'Varias veces al día'
  }
}

export function describeRutina(r: RutinaRow): string {
  const days = [...r.weekdays]
    .sort((a, b) => a - b)
    .map((d) => WEEKDAY_SHORT[d - 1])
    .join(', ')
  let base: string
  if (r.frequency === 'intraday') {
    base = describeInterval(r.interval_min)
  } else if (r.frequency === 'weekly') {
    base = r.is_flexible
      ? 'Una vez por semana · cualquier día'
      : r.weekdays.length === 7
        ? 'Todos los días'
        : `Cada semana · ${days}`
  } else if (r.frequency === 'biweekly') {
    base = `Cada 15 días · ${days}`
  } else {
    base = r.is_flexible ? 'Una vez al mes · cualquier día' : `Cada mes · día ${r.month_day}`
  }
  const time = formatTimeRange(r)
  return time ? `${base} · ${time}` : base
}

export function formatDateKeyShort(key: string): string {
  const { y, m, d } = keyParts(key)
  return new Date(y, m - 1, d).toLocaleDateString('es-CO', {
    day: 'numeric',
    month: 'short',
  })
}

export function formatDateKeyLong(key: string): string {
  const { y, m, d } = keyParts(key)
  const label = new Date(y, m - 1, d).toLocaleDateString('es-CO', {
    weekday: 'long',
    day: 'numeric',
    month: 'long',
  })
  return label.charAt(0).toUpperCase() + label.slice(1)
}

export function describeRange(r: RutinaRow): string {
  return r.ends_on
    ? `Del ${formatDateKeyShort(r.starts_on)} al ${formatDateKeyShort(r.ends_on)}`
    : `Desde el ${formatDateKeyShort(r.starts_on)} · sin fecha fin`
}
