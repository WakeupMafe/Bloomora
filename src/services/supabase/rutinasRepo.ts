import type { SupabaseClient } from '@supabase/supabase-js'
import { computeNextAgendaBlockMinutes } from '@/hooks/useListItemAgendaMutations'
import { insertAgendaTask, listAgendaTasks } from '@/services/supabase/agendaRepo'
import type {
  RutinaInput,
  RutinaOccurrenceRow,
  RutinaOccurrenceStatus,
  RutinaRow,
} from '@/types/rutinas'

const RUTINA_COLUMNS =
  'id, user_cedula, title, emoji, color, notes, frequency, weekdays, is_flexible, month_day, interval_min, start_min, end_min, same_day_min, alarm_min, starts_on, ends_on, remind_before, remind_same_day, remind_after, auto_to_hoy, is_active, created_at, updated_at'
const OCC_COLUMNS = 'id, activity_id, occurrence_date, status, task_id, done_at'
const OCC_TABLE = 'recurring_activity_occurrences'

function normalizeRutina(row: unknown): RutinaRow {
  const r = row as RutinaRow
  return {
    ...r,
    id: Number(r.id),
    weekdays: (r.weekdays ?? []).map(Number),
    interval_min:
      r.interval_min == null ? null : (Number(r.interval_min) as RutinaRow['interval_min']),
    same_day_min: r.same_day_min == null ? null : Number(r.same_day_min),
    alarm_min: r.alarm_min == null ? null : Number(r.alarm_min),
  }
}

function normalizeOccurrence(row: unknown): RutinaOccurrenceRow {
  const o = row as RutinaOccurrenceRow
  return {
    ...o,
    id: Number(o.id),
    activity_id: Number(o.activity_id),
    task_id: o.task_id == null ? null : Number(o.task_id),
  }
}

export async function listRutinas(
  sb: SupabaseClient,
  cedula: string,
): Promise<RutinaRow[]> {
  const { data, error } = await sb
    .from('recurring_activities')
    .select(RUTINA_COLUMNS)
    .eq('user_cedula', cedula)
    .order('start_min', { ascending: true, nullsFirst: false })
    .order('id', { ascending: true })
  if (error) throw error
  return (data ?? []).map(normalizeRutina)
}

export async function insertRutina(
  sb: SupabaseClient,
  cedula: string,
  input: RutinaInput,
): Promise<number> {
  const { data, error } = await sb
    .from('recurring_activities')
    .insert({ ...input, title: input.title.trim(), user_cedula: cedula })
    .select('id')
    .single()
  if (error) throw error
  return Number((data as { id: number }).id)
}

export async function updateRutina(
  sb: SupabaseClient,
  id: number,
  patch: Partial<RutinaInput>,
): Promise<void> {
  const clean = patch.title !== undefined ? { ...patch, title: patch.title.trim() } : patch
  const { error } = await sb.from('recurring_activities').update(clean).eq('id', id)
  if (error) throw error
}

export async function deleteRutina(sb: SupabaseClient, id: number): Promise<void> {
  const { error } = await sb.from('recurring_activities').delete().eq('id', id)
  if (error) throw error
}

export async function listRutinaOccurrences(
  sb: SupabaseClient,
  cedula: string,
  fromKey: string,
  toKey: string,
): Promise<RutinaOccurrenceRow[]> {
  const { data, error } = await sb
    .from(OCC_TABLE)
    .select(OCC_COLUMNS)
    .eq('user_cedula', cedula)
    .gte('occurrence_date', fromKey)
    .lte('occurrence_date', toKey)
  if (error) throw error
  return (data ?? []).map(normalizeOccurrence)
}

async function getOccurrence(
  sb: SupabaseClient,
  activityId: number,
  occurrenceDate: string,
): Promise<RutinaOccurrenceRow | null> {
  const { data, error } = await sb
    .from(OCC_TABLE)
    .select(OCC_COLUMNS)
    .eq('activity_id', activityId)
    .eq('occurrence_date', occurrenceDate)
    .maybeSingle()
  if (error) throw error
  return data ? normalizeOccurrence(data) : null
}

/** Marca Hecha / Pendiente / Omitida. Si ya está en Hoy, sincroniza la tarea. */
export async function setRutinaOccurrenceStatus(
  sb: SupabaseClient,
  cedula: string,
  vars: { activityId: number; occurrenceDate: string; status: RutinaOccurrenceStatus },
): Promise<RutinaOccurrenceRow> {
  const done = vars.status === 'done'
  const nowIso = new Date().toISOString()
  const { data, error } = await sb
    .from(OCC_TABLE)
    .upsert(
      {
        user_cedula: cedula,
        activity_id: vars.activityId,
        occurrence_date: vars.occurrenceDate,
        status: vars.status,
        done_at: done ? nowIso : null,
      },
      { onConflict: 'activity_id,occurrence_date' },
    )
    .select(OCC_COLUMNS)
    .single()
  if (error) throw error
  const occ = normalizeOccurrence(data)
  if (occ.task_id != null && vars.status !== 'skipped') {
    const { error: tErr } = await sb
      .from('tasks')
      .update({ status: done ? 'completed' : 'pending', completed_at: done ? nowIso : null })
      .eq('id', occ.task_id)
    if (tErr) throw tErr
  }
  return occ
}

/**
 * Lleva la ocurrencia a la agenda del día `dayKey` como tarea (source = 'recurring').
 * Nunca duplica: reserva la fila única (activity_id, occurrence_date) y solo enlaza
 * si `task_id` sigue vacío; si otra pestaña ganó, borra la tarea sobrante.
 */
export async function sendRutinaToHoy(
  sb: SupabaseClient,
  cedula: string,
  vars: { rutina: RutinaRow; occurrenceDate: string; dayKey: string },
): Promise<{ created: boolean; taskId: number | null }> {
  const { rutina, occurrenceDate, dayKey } = vars

  const { error: reserveErr } = await sb.from(OCC_TABLE).upsert(
    {
      user_cedula: cedula,
      activity_id: rutina.id,
      occurrence_date: occurrenceDate,
      status: 'pending',
    },
    { onConflict: 'activity_id,occurrence_date', ignoreDuplicates: true },
  )
  if (reserveErr) throw reserveErr

  const occ = await getOccurrence(sb, rutina.id, occurrenceDate)
  if (!occ) throw new Error('No se pudo preparar la rutina.')
  if (occ.task_id != null) return { created: false, taskId: occ.task_id }

  let startMin = rutina.start_min
  let endMin = rutina.end_min
  if (startMin == null || endMin == null) {
    const tasks = await listAgendaTasks(sb, cedula, dayKey)
    const next = computeNextAgendaBlockMinutes(tasks)
    startMin = next.startMin
    endMin = next.endMin
  }

  const taskId = await insertAgendaTask(sb, {
    user_cedula: cedula,
    task_date: dayKey,
    title: `${rutina.emoji ? `${rutina.emoji} ` : ''}${rutina.title}`,
    start_min: startMin,
    end_min: endMin,
    completed: occ.status === 'done',
    source: 'recurring',
  })

  const { data: linked, error: linkErr } = await sb
    .from(OCC_TABLE)
    .update({ task_id: taskId })
    .eq('id', occ.id)
    .is('task_id', null)
    .select('id')
  if (linkErr || !linked?.length) {
    await sb.from('tasks').delete().eq('id', taskId)
    if (linkErr) throw linkErr
    const again = await getOccurrence(sb, rutina.id, occurrenceDate)
    return { created: false, taskId: again?.task_id ?? null }
  }
  return { created: true, taskId }
}
