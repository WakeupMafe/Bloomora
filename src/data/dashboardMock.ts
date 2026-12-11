/** Vista de dashboard antes de conectar Supabase — reemplazar por queries reales. */
import type { GoalEstado, GoalProgressMeta } from '@/features/goals/goalProgress'
import type {
  GoalCategoria,
  GoalMarkValue,
  GoalMeasure,
} from '@/features/goals/goalMeasure'

export type AgendaSubtask = {
  id: string
  title: string
  completed: boolean
}

export type AgendaTask = {
  id: string
  title: string
  /** minutos desde medianoche */
  startMin: number
  endMin: number
  completed: boolean
  /** Pasos opcionales (tabla `subtasks` en Supabase). */
  subtasks: AgendaSubtask[]
  /** C11: metas vinculadas por `task_goal_links`. */
  goalIds?: string[]
}

export type MockGoalRow = {
  id: string
  title: string
  /** Nombre sin emoji (title = `${icon} ${name}`). */
  name?: string
  /** Emoji de la meta (columna goals.icon o el emoji inicial de un título viejo). */
  icon?: string
  description?: string | null
  percent: number
  variant: 'bar' | 'days' | 'pages'
  tipo: 'habito' | 'frecuencia' | 'objetivo' | 'tiempo'
  frecuencia: 'diario' | 'semanal' | 'mensual' | 'personalizada'
  progreso: number
  objetivo: number
  streak: number
  /** Mejor racha histórica (días; semanas en metas semanales). */
  bestStreak?: number
  /** Texto de racha listo: "3 días seguidos" / "2 semanas seguidas". */
  streakLabel?: string
  /** Días marcados en toda la historia. */
  totalMarkedDays?: number
  categoria: GoalCategoria
  /** C11: cómo se mide cada día. Sin dato = «Cumplí / no cumplí». */
  measure?: GoalMeasure
  /** C11: valores por día (`YYYY-MM-DD`) para metas con cantidad o macros. */
  dayValues?: Record<string, GoalMarkValue>
  prioridad: 'Alta' | 'Media' | 'Baja'
  estado: GoalEstado
  fecha_inicio: string | null
  fecha_fin: string | null
  label?: string
  accent: 'lavender' | 'green' | 'sky'
  /**
   * Días completados por mes (`YYYY-MM` → días 1–31).
   * Cada mes tiene su propio estado en el tracker.
   */
  completedDaysByMonth?: Record<string, number[]>
  /** Id de paleta (`p01`…`p18`, `v01`…`v12`) para días completados en el tracker. */
  trackerColorId?: string
  /** Datos para recalcular el progreso (goalProgress.ts) sin volver a pedir la meta. */
  progressMeta?: GoalProgressMeta
  reminder?: {
    enabled: boolean
    timeMin: number | null
    days: number[]
    sound: string
  }
}

/** Nombre nuevo del tipo de meta en UI. MockGoalRow queda como alias temporal. */
export type GoalView = MockGoalRow

export const mockProfileFirstName = 'Mafe'

/** Demo perfil — sustituir por usuario autenticado. */
export const mockProfileEmail = 'mafe123@email.com'

/** Semilla solo para el día “hoy” al cargar (resto de días vacíos). */
export const mockTodayTasksSeed: AgendaTask[] = [
  {
    id: '1',
    title: 'Meditar y Orar',
    startMin: 5 * 60 + 30,
    endMin: 6 * 60,
    completed: true,
    subtasks: [],
  },
  {
    id: '2',
    title: 'Organizar habitación',
    startMin: 6 * 60,
    endMin: 6 * 60 + 30,
    completed: true,
    subtasks: [],
  },
  {
    id: '3',
    title: 'Rutina de Skin Care',
    startMin: 6 * 60 + 30,
    endMin: 7 * 60,
    completed: false,
    subtasks: [],
  },
  {
    id: '4',
    title: 'Trabajar en proyecto',
    startMin: 7 * 60 + 30,
    endMin: 16 * 60 + 30,
    completed: false,
    subtasks: [],
  },
]

/** Primera tarea del día si no hay ninguna (5:30). */
export const defaultFirstBlockStartMin = 5 * 60 + 30

export const defaultNewBlockDurationMin = 30

export const mockGoalsOverallPercent = 60

export const mockGoalRows: MockGoalRow[] = [
  {
    id: 'g1',
    title: 'Estudiar Inglés',
    percent: 45,
    variant: 'bar',
    tipo: 'objetivo',
    frecuencia: 'diario',
    progreso: 45,
    objetivo: 100,
    streak: 3,
    categoria: 'Productividad',
    prioridad: 'Alta',
    estado: 'Activa',
    fecha_inicio: '2026-04-01',
    fecha_fin: null,
    accent: 'lavender',
  },
  {
    id: 'g2',
    title: 'Hacer Ejercicio',
    percent: 60,
    variant: 'days',
    tipo: 'habito',
    frecuencia: 'diario',
    progreso: 3,
    objetivo: 5,
    streak: 2,
    categoria: 'Salud y bienestar',
    prioridad: 'Alta',
    estado: 'Activa',
    fecha_inicio: '2026-04-01',
    fecha_fin: null,
    label: '3 / 5 días',
    accent: 'green',
  },
  {
    id: 'g3',
    title: 'Leer un Libro',
    percent: 60,
    variant: 'pages',
    tipo: 'objetivo',
    frecuencia: 'diario',
    progreso: 120,
    objetivo: 200,
    streak: 4,
    categoria: 'Productividad',
    prioridad: 'Media',
    estado: 'Activa',
    fecha_inicio: '2026-04-01',
    fecha_fin: null,
    label: '120 / 200 páginas',
    accent: 'sky',
  },
]
