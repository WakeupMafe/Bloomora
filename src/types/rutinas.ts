/** Rutinas (actividades recurrentes) — alineado con `public.recurring_activities`. */
export type RutinaFrequency = 'weekly' | 'biweekly' | 'monthly' | 'intraday'
/** Minutos entre avisos cuando frequency = 'intraday'. */
export type RutinaIntervalMin = 30 | 120 | 240 | 480
export type RutinaOccurrenceStatus = 'pending' | 'done' | 'skipped'

export type RutinaRow = {
  id: number
  user_cedula: string
  title: string
  emoji: string | null
  color: string | null
  notes: string | null
  frequency: RutinaFrequency
  /** 1 = lunes … 7 = domingo */
  weekdays: number[]
  is_flexible: boolean
  month_day: number | null
  /** Solo con frequency = 'intraday': 30 | 120 | 240 | 480 */
  interval_min: RutinaIntervalMin | null
  start_min: number | null
  end_min: number | null
  /**
   * Minutos desde medianoche del aviso «El mismo día» (solo Sin horario).
   * null = 7:00 am.
   */
  same_day_min: number | null
  /**
   * Minutos desde medianoche del modo Alarma (una sola hora ese día).
   * null = no usa modo alarma.
   */
  alarm_min: number | null
  starts_on: string
  ends_on: string | null
  remind_before: boolean
  remind_same_day: boolean
  remind_after: boolean
  auto_to_hoy: boolean
  is_active: boolean
  created_at: string
  updated_at: string
}

export type RutinaInput = Omit<
  RutinaRow,
  'id' | 'user_cedula' | 'created_at' | 'updated_at'
>

export type RutinaOccurrenceRow = {
  id: number
  activity_id: number
  occurrence_date: string
  status: RutinaOccurrenceStatus
  task_id: number | null
  done_at: string | null
}

export type RutinaDayItem = {
  rutina: RutinaRow
  /** Fecha de la ocurrencia. En flexibles: lunes de la semana o día 1 del mes. */
  occurrenceDate: string
  occurrence: RutinaOccurrenceRow | null
  flexible: boolean
}
