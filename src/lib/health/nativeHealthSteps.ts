import type { QueryClient } from '@tanstack/react-query'
import type { MockGoalRow } from '@/data/dashboardMock'
import {
  goalsQueryKey,
  mergeGoalDayMarkResults,
  pendingGoalDayVars,
} from '@/features/goals/goalDayMarkState'
import { goalDateKey } from '@/features/goals/goalMeasure'
import { isBloomoraNativeApp } from '@/lib/nativePlatform'
import { syncGoalWidgetSnapshot } from '@/lib/widgets/nativeGoalWidget'
import { setGoalDayMark } from '@/services/supabase/goalMarksRepo'
import { requireSupabase } from '@/services/supabase/typedClient'

/** b22 · Pasos diarios de Health Connect (plugin nativo `BloomoraHealth`, solo APK). */

export type HealthAvailability = 'available' | 'update_required' | 'unavailable'

export type HealthStatus = {
  availability: HealthAvailability
  hasStepsPermission: boolean
}

export type TodaySteps = { steps: number; dateIso: string }

type BloomoraHealthPlugin = {
  getStatus: () => Promise<HealthStatus>
  requestStepsPermission: () => Promise<{ granted: boolean; openedStore?: boolean }>
  getTodaySteps: () => Promise<TodaySteps>
  openHealthConnectSettings: () => Promise<void>
}

const UNAVAILABLE: HealthStatus = { availability: 'unavailable', hasStepsPermission: false }

let cachedPlugin: BloomoraHealthPlugin | null = null

/**
 * Ejecuta `run` con el plugin. No se devuelve el plugin desde una función async: su proxy
 * responde a `.then` como si fuera un método nativo y la promesa no resolvería.
 */
async function withPlugin<T>(run: (plugin: BloomoraHealthPlugin) => Promise<T>): Promise<T> {
  if (!isBloomoraNativeApp()) throw new Error('Health Connect solo está en la app Android')
  if (!cachedPlugin) {
    const { registerPlugin } = await import('@capacitor/core')
    cachedPlugin ??= registerPlugin<BloomoraHealthPlugin>('BloomoraHealth')
  }
  return run(cachedPlugin)
}

/** En web/PC, o en una APK sin el plugin, responde «no disponible» sin lanzar. */
export async function getHealthStatus(): Promise<HealthStatus> {
  if (!isBloomoraNativeApp()) return UNAVAILABLE
  try {
    return await withPlugin((plugin) => plugin.getStatus())
  } catch {
    return UNAVAILABLE
  }
}

export function requestStepsPermission(): Promise<{ granted: boolean; openedStore?: boolean }> {
  return withPlugin((plugin) => plugin.requestStepsPermission())
}

export function getTodaySteps(): Promise<TodaySteps> {
  return withPlugin((plugin) => plugin.getTodaySteps())
}

export function openHealthConnectSettings(): Promise<void> {
  return withPlugin((plugin) => plugin.openHealthConnectSettings())
}

/* ── Meta vinculada (una sola por celular) ── */

const LINK_KEY = 'bloomora:health-steps-link'

export type HealthStepsLink = {
  goalId: string
  /** Epoch ms de la última lectura correcta; `null` si aún no hay. */
  lastSyncAt: number | null
}

export function readHealthStepsLink(): HealthStepsLink | null {
  try {
    const raw = JSON.parse(localStorage.getItem(LINK_KEY) ?? 'null') as Partial<HealthStepsLink> | null
    if (!raw || typeof raw.goalId !== 'string' || !raw.goalId) return null
    return {
      goalId: raw.goalId,
      lastSyncAt: typeof raw.lastSyncAt === 'number' ? raw.lastSyncAt : null,
    }
  } catch {
    return null
  }
}

function writeHealthStepsLink(link: HealthStepsLink): void {
  try {
    localStorage.setItem(LINK_KEY, JSON.stringify(link))
  } catch {
    /* almacenamiento bloqueado */
  }
}

export function linkHealthSteps(goalId: string): void {
  writeHealthStepsLink({ goalId, lastSyncAt: null })
}

export function unlinkHealthSteps(): void {
  try {
    localStorage.removeItem(LINK_KEY)
  } catch {
    /* almacenamiento bloqueado */
  }
}

/** Solo metas con cantidad y objetivo diario. */
export function canLinkHealthSteps(goal: Pick<MockGoalRow, 'measure'>): boolean {
  return goal.measure?.kind === 'amount' && (goal.measure.dailyTarget ?? 0) > 0
}

/* ── Sincronización ── */

export type HealthSyncResult = {
  outcome: 'saved' | 'unchanged' | 'no-steps' | 'skipped'
  steps: number | null
}

function cachedGoal(qc: QueryClient, cedula: string, goalId: string): MockGoalRow | undefined {
  return qc
    .getQueryData<MockGoalRow[]>(goalsQueryKey(cedula))
    ?.find((goal) => goal.id === goalId)
}

async function runSync(
  qc: QueryClient,
  cedula: string,
  goalId: string,
): Promise<HealthSyncResult> {
  const { steps, dateIso } = await getTodaySteps()

  const markSynced = () => {
    if (readHealthStepsLink()?.goalId === goalId) {
      writeHealthStepsLink({ goalId, lastSyncAt: Date.now() })
    }
  }

  const goal = cachedGoal(qc, cedula, goalId)
  if (!goal || !canLinkHealthSteps(goal)) return { outcome: 'skipped', steps }
  if (steps <= 0) {
    markSynced()
    return { outcome: 'no-steps', steps }
  }
  if (goal.dayValues?.[dateIso]?.amount === steps) {
    markSynced()
    return { outcome: 'unchanged', steps }
  }
  /* Hay un guardado manual de ese mismo día en vuelo: no lo pises. */
  const editing = pendingGoalDayVars(qc, cedula).some(
    (vars) =>
      vars.goalId === goalId && goalDateKey(vars.year, vars.monthIndex0, vars.day) === dateIso,
  )
  if (editing) return { outcome: 'skipped', steps }

  /* `done: true` también con avance parcial, igual que el registro manual: con `false` la RPC
     borra la fila del día y se perdería la cantidad. El porcentaje sale de `amount`. */
  const result = await setGoalDayMark(requireSupabase(), {
    goalId: Number(goalId),
    userCedula: cedula,
    date: dateIso,
    done: true,
    amount: steps,
  })
  mergeGoalDayMarkResults(qc, cedula, [result])
  const queryKey = goalsQueryKey(cedula)
  /* Una recarga iniciada antes de guardar traería el valor viejo: se reinicia. */
  if (qc.isFetching({ queryKey }) > 0) void qc.invalidateQueries({ queryKey })
  markSynced()
  await syncGoalWidgetSnapshot(cachedGoal(qc, cedula, goalId))
  return { outcome: 'saved', steps }
}

let running: { goalId: string; promise: Promise<HealthSyncResult> } | null = null

/** Lee los pasos de hoy y los guarda en la meta si cambiaron. Lanza si algo falla. */
export function syncHealthStepsToGoal(
  qc: QueryClient,
  cedula: string,
  goalId: string,
): Promise<HealthSyncResult> {
  if (running?.goalId === goalId) return running.promise
  const promise = runSync(qc, cedula, goalId).finally(() => {
    if (running?.promise === promise) running = null
  })
  running = { goalId, promise }
  return promise
}

const SILENT_THROTTLE_MS = 60_000
let lastSilentAt = 0

async function syncLinkedGoalSilently(qc: QueryClient, cedula: string): Promise<void> {
  const link = readHealthStepsLink()
  if (!link || !cachedGoal(qc, cedula, link.goalId)) return
  const now = Date.now()
  if (now - lastSilentAt < SILENT_THROTTLE_MS) return
  lastSilentAt = now
  try {
    const status = await getHealthStatus()
    if (!status.hasStepsPermission) return
    await syncHealthStepsToGoal(qc, cedula, link.goalId)
  } catch {
    /* sin conexión o sin permiso: se reintenta en la próxima apertura */
  }
}

/** Avisa cada vez que la app vuelve a primer plano. Devuelve la función para dejar de escuchar. */
export function onAppForeground(callback: () => void): () => void {
  if (!isBloomoraNativeApp()) return () => undefined
  let cancelled = false
  let remove: (() => void) | undefined
  void import('@capacitor/app')
    .then(({ App }) =>
      App.addListener('appStateChange', ({ isActive }) => {
        if (isActive && !cancelled) callback()
      }),
    )
    .then((handle) => {
      if (cancelled) void handle.remove()
      else remove = () => void handle.remove()
    })
    .catch(() => undefined)
  return () => {
    cancelled = true
    remove?.()
  }
}

let session: { qc: QueryClient; cedula: string } | null = null
let foregroundListening = false

/**
 * Sincroniza en silencio ahora y en cada regreso a primer plano. `useBloomoraGoals` se monta
 * en varios componentes a la vez: el listener es único y el throttle evita lecturas repetidas.
 */
export function startHealthStepsAutoSync(qc: QueryClient, cedula: string): void {
  if (!isBloomoraNativeApp()) return
  session = { qc, cedula }
  if (!foregroundListening) {
    foregroundListening = true
    onAppForeground(() => {
      if (session) void syncLinkedGoalSilently(session.qc, session.cedula)
    })
  }
  void syncLinkedGoalSilently(qc, cedula)
}

/** Al cerrar sesión: el listener sigue instalado, pero ya no escribe en ninguna cuenta. */
export function stopHealthStepsAutoSync(): void {
  session = null
}
