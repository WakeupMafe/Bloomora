import type { MockGoalRow } from '@/data/dashboardMock'
import {
  goalProgressUiFields,
  type GoalProgressMeta,
} from '@/features/goals/goalProgress'
import {
  goalMeasureFromRow,
  normalizeCategoria,
  type GoalMarkValue,
} from '@/features/goals/goalMeasure'
import { monthKey } from '@/features/goals/goalTrackerUtils'
import type { GoalDbRow } from '@/services/supabase/goalsRepo'

function uiVariant(row: GoalDbRow): MockGoalRow['variant'] {
  const v = row.variant as MockGoalRow['variant'] | undefined
  if (v === 'bar' || v === 'days' || v === 'pages') return v
  if (row.goal_type === 'habit') return 'days'
  return 'bar'
}

function uiAccent(row: GoalDbRow): MockGoalRow['accent'] {
  const a = row.accent as MockGoalRow['accent'] | undefined
  if (a === 'lavender' || a === 'green' || a === 'sky') return a
  return 'lavender'
}

/** YYYY-MM-DD en calendario local (igual que toStartDate), nunca UTC de ISO. */
function localYmdFromTimestamp(iso: string | null | undefined): string | null {
  if (!iso) return null
  const d = new Date(iso)
  if (Number.isNaN(d.getTime())) return null
  const y = d.getFullYear()
  const m = String(d.getMonth() + 1).padStart(2, '0')
  const day = String(d.getDate()).padStart(2, '0')
  return `${y}-${m}-${day}`
}

export function dbGoalToUi(
  row: GoalDbRow,
  completedDaysByMonth: Record<string, number[]>,
  stats?: { totalDays?: number; currentStreak?: number },
  dayValues?: Record<string, GoalMarkValue>,
): MockGoalRow {
  const meta: GoalProgressMeta = {
    goalType: row.goal_type,
    frequency: row.frequency,
    unit: row.unit,
    targetValue: row.target_value,
    startDate: row.start_date ?? localYmdFromTimestamp(row.created_at),
    endDate: row.end_date,
    legacyLabel: row.progress_label ?? null,
    logs: [],
  }
  const ui = goalProgressUiFields(meta, completedDaysByMonth)
  // Meta de un mes concreto: el conteo sigue siendo solo el mes actual.
  const monthly = row.frequency === 'monthly'
  const now = new Date()
  const objetivo = monthly
    ? row.target_value != null
      ? Number(row.target_value)
      : 30
    : ui.objetivo
  const progreso = monthly
    ? (completedDaysByMonth[monthKey(now.getFullYear(), now.getMonth())] ?? [])
        .length
    : ui.progreso
  const percent = monthly
    ? objetivo > 0
      ? Math.min(100, Math.round((progreso / objetivo) * 100))
      : 0
    : ui.percent
  const tipo: MockGoalRow['tipo'] =
    row.goal_type === 'habit'
      ? row.frequency?.startsWith('weekly')
        ? 'frecuencia'
        : 'habito'
      : row.unit === 'horas'
        ? 'tiempo'
        : 'objetivo'
  const frecuencia: MockGoalRow['frecuencia'] =
    row.frequency === 'daily'
      ? 'diario'
      : row.frequency?.startsWith('weekly')
        ? 'semanal'
        : row.frequency === 'monthly'
          ? 'mensual'
          : 'personalizada'
  const estado: MockGoalRow['estado'] =
    row.status === 'completed'
      ? 'Completada'
      : row.status === 'paused'
        ? 'Pausada'
        : 'Activa'
  const categoria: MockGoalRow['categoria'] = normalizeCategoria(row.categoria)
  const prioridadRaw = row.prioridad ?? 'Media'
  const prioridad: MockGoalRow['prioridad'] =
    prioridadRaw === 'Alta' || prioridadRaw === 'Baja' || prioridadRaw === 'Media'
      ? prioridadRaw
      : 'Media'

  return {
    id: String(row.id),
    title: row.title,
    icon: row.icon || undefined,
    description: row.description ?? null,
    percent,
    variant: uiVariant(row),
    tipo,
    frecuencia,
    progreso,
    objetivo,
    streak: stats?.currentStreak ?? ui.streak,
    bestStreak: ui.bestStreak,
    streakLabel: ui.streakLabel,
    totalMarkedDays: ui.totalMarkedDays,
    categoria,
    measure: goalMeasureFromRow(row),
    dayValues:
      dayValues && Object.keys(dayValues).length > 0 ? dayValues : undefined,
    prioridad,
    estado,
    fecha_inicio: row.start_date ?? localYmdFromTimestamp(row.created_at) ?? null,
    fecha_fin: row.end_date ?? null,
    label: monthly ? (row.progress_label ?? undefined) : ui.label,
    progressMeta: meta,
    accent: uiAccent(row),
    trackerColorId: row.tracker_color_id ?? undefined,
    reminder: {
      enabled: row.reminder_enabled === true,
      timeMin: row.reminder_time_min ?? null,
      days: row.reminder_days ?? [],
      sound: row.reminder_sound ?? 'amanecer',
    },
    completedDaysByMonth:
      Object.keys(completedDaysByMonth).length > 0
        ? completedDaysByMonth
        : undefined,
  }
}
