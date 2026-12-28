import { isBloomoraNativeApp } from '@/lib/nativePlatform'

/** Mismos grupos que bloomoraPush (evitar import circular). */
export type NativePushGroup =
  | 'tabata'
  | 'pomodoro'
  | 'agenda'
  | 'goals-sad'
  | 'goals-alarm'
  | 'rutinas'

export type NativePushItem = {
  sendAt: number
  title: string
  body: string
  tag?: string
  url?: string
  /** Tipo nativo (p. ej. 'rutina-alarm'); si falta, se usa el grupo. */
  kind?: string
}

/** Ids planificados de alarmas de rutina (AlarmManager only). Fuera del rango salt de 'rutinas'. */
const RUTINA_ALARM_PLANNED_BASE = 8_100_000
const RUTINA_ALARM_PLANNED_SPAN = 90_000
/** Id de pospuesto activo por rutina — el reprogramado JS no cancela este rango. */
const RUTINA_ALARM_SNOOZE_BASE = 8_200_000
const RUTINA_ALARM_IDS_KEY = 'bloomora-rutina-alarm-native-ids'
const RUTINA_ALARM_RUTINA_IDS_KEY = 'bloomora-rutina-alarm-rutina-ids'

export function rutinaAlarmPlannedId(
  rutinaId: number,
  dayKey: string,
  used?: Set<number>,
): number {
  let h = rutinaId | 0
  for (let i = 0; i < dayKey.length; i += 1) {
    h = (Math.imul(h, 31) + dayKey.charCodeAt(i)) | 0
  }
  let id = RUTINA_ALARM_PLANNED_BASE + (Math.abs(h) % RUTINA_ALARM_PLANNED_SPAN)
  if (used) {
    let n = 0
    while (used.has(id) && n < RUTINA_ALARM_PLANNED_SPAN) {
      n += 1
      id =
        RUTINA_ALARM_PLANNED_BASE +
        ((Math.abs(h) + n) % RUTINA_ALARM_PLANNED_SPAN)
    }
    used.add(id)
  }
  return id
}

export function rutinaAlarmSnoozeId(rutinaId: number): number {
  return RUTINA_ALARM_SNOOZE_BASE + (Math.abs(rutinaId) % 299_999)
}

function readRutinaAlarmPlannedIds(): number[] {
  return readRutinaAlarmPlannedAlarms().map((a) => a.id)
}

function writeRutinaAlarmPlannedIds(ids: number[]): void {
  try {
    window.localStorage.setItem(RUTINA_ALARM_IDS_KEY, JSON.stringify(ids))
  } catch {
    /* sin storage */
  }
}

function readRutinaAlarmPlannedAlarms(): StoredNativeAlarm[] {
  return readStoredNativeAlarms(RUTINA_ALARM_IDS_KEY)
}

function writeRutinaAlarmPlannedAlarms(alarms: StoredNativeAlarm[]): void {
  writeStoredNativeAlarms(RUTINA_ALARM_IDS_KEY, alarms)
}

function readKnownAlarmRutinaIds(): number[] {
  try {
    const raw = window.localStorage.getItem(RUTINA_ALARM_RUTINA_IDS_KEY)
    const parsed: unknown = raw ? JSON.parse(raw) : []
    return Array.isArray(parsed)
      ? parsed.map(Number).filter((n) => Number.isFinite(n) && n > 0)
      : []
  } catch {
    return []
  }
}

function writeKnownAlarmRutinaIds(ids: number[]): void {
  try {
    window.localStorage.setItem(RUTINA_ALARM_RUTINA_IDS_KEY, JSON.stringify(ids))
  } catch {
    /* sin storage */
  }
}

function rutinaIdFromAlarmTag(tag?: string): number | null {
  if (!tag) return null
  const m = /^bloomora-rutina-(\d+)-alarm-/.exec(tag)
  return m ? Number(m[1]) : null
}

/** Cancela pospuestos nativos de las rutinas indicadas (hecho / edit / borrar). */
export function cancelRutinaAlarmSnoozes(rutinaIds: number[]): Promise<void> {
  if (!isBloomoraNativeApp() || rutinaIds.length === 0) return Promise.resolve()
  const ids = [...new Set(rutinaIds.map(rutinaAlarmSnoozeId))]
  return enqueue('rutinas', () => cancelDeskClockAlarms(ids))
}

export type NativeNotificationExtra = {
  kind?: string
  goalId?: string
  rutinaId?: string
  tag?: string
  url?: string
}

type PermissionState = 'prompt' | 'prompt-with-rationale' | 'granted' | 'denied'

type ScheduledNotification = {
  id: number
  title: string
  body: string
  channelId: string
  schedule: { at: Date; allowWhileIdle: boolean }
  extra?: NativeNotificationExtra
  sound?: string
  ongoing?: boolean
  autoCancel?: boolean
  /** Android: heads-up + prioridad alta; ayuda a abrir sobre otras apps. */
  foreground?: boolean
}

type LocalNotificationsPlugin = {
  checkPermissions: () => Promise<{ display: PermissionState }>
  requestPermissions: () => Promise<{ display: PermissionState }>
  createChannel: (opts: {
    id: string
    name: string
    description: string
    importance: number
    visibility: number
    vibration: boolean
    lights: boolean
    lightColor: string
    sound?: string
  }) => Promise<void>
  deleteChannel?: (opts: { id: string }) => Promise<void>
  schedule: (opts: { notifications: ScheduledNotification[] }) => Promise<void>
  cancel: (opts: { notifications: Array<{ id: number }> }) => Promise<void>
  getPending: () => Promise<{ notifications: Array<{ id: number }> }>
  checkExactNotificationSetting?: () => Promise<{ exact_alarm: string }>
  changeExactNotificationSetting?: () => Promise<void>
  addListener?: (
    event: string,
    cb: (event: {
      notification?: { extra?: NativeNotificationExtra; id?: number }
      actionId?: string
    }) => void,
  ) => Promise<{ remove: () => void | Promise<void> }> | { remove: () => void | Promise<void> }
}

/**
 * v3: canales nuevos. Los viejos (bloomora-alarms) apuntaban a raw/default
 * que NO existe en la APK y en Infinix/Android eso deja el canal mudo o muerto.
 */
const CHANNEL_ALERTS = 'bloomora-alerts-v3'
const CHANNEL_ALARMS = 'bloomora-alarms-v3'
const LEGACY_CHANNELS = ['bloomora-alerts', 'bloomora-alarms'] as const

const ID_BASE: Record<NativePushGroup | 'test', number> = {
  tabata: 1_000_000,
  pomodoro: 2_000_000,
  agenda: 3_000_000,
  'goals-sad': 4_000_000,
  'goals-alarm': 5_000_000,
  rutinas: 6_000_000,
  test: 9_000_000,
}
const ID_SPAN = 999_999
/** C34 · Tope global (nativas + LocalNotifications) bajo el límite duro de Android (500). */
const GLOBAL_ALARM_CAP = 300
/** C34 · Topes por grupo; la suma queda muy por debajo de GLOBAL_ALARM_CAP. */
const GROUP_MAX_ITEMS: Record<NativePushGroup, number> = {
  tabata: 30,
  pomodoro: 1,
  agenda: 80,
  'goals-sad': 30,
  'goals-alarm': 40,
  rutinas: 80,
}
/** Id fijo del aviso de fin de Pomodoro (fuera del rango de LocalNotifications). */
const POMODORO_ALARM_ID = ID_BASE.pomodoro + ID_SPAN


const queues = new Map<string, Promise<void>>()
let readyPromise: Promise<boolean> | null = null
let cachedPlugin: LocalNotificationsPlugin | null | undefined
let cachedAlarmPlugin: BloomoraAlarmPlugin | null | undefined
const lastNativeGroupItems = new Map<NativePushGroup, NativePushItem[]>()

export const NATIVE_NOTIFICATIONS_PANEL_EVENT = 'bloomora:open-notifications-panel'
export const NATIVE_NOTIFICATIONS_READY_EVENT = 'bloomora:native-notifications-ready'

export function openNativeNotificationsPanel(): void {
  try {
    window.dispatchEvent(new Event(NATIVE_NOTIFICATIONS_PANEL_EVENT))
  } catch {
    /* ignore */
  }
}

export function nativePermissionsIncomplete(
  status: NativePermissionStatus,
): boolean {
  return (
    !status.notifications ||
    !status.exactAlarms ||
    !status.fullScreenIntent ||
    !status.overlay ||
    !status.battery
  )
}

/** Grupos que usan AlarmManager nativo (estilo Reloj). Agenda (C20) usa SOLO este camino. */
const NATIVE_ALARM_GROUPS = new Set<NativePushGroup | 'test'>([
  'goals-alarm',
  'rutinas',
  'pomodoro',
  'agenda',
  'tabata',
  'goals-sad',
  'test',
])

export type NativePermissionStatus = {
  notifications: boolean
  exactAlarms: boolean
  fullScreenIntent: boolean
  overlay: boolean
  battery: boolean
}

type BloomoraAlarmPlugin = {
  schedule: (opts: {
    alarms: Array<{
      id: number
      at: number
      title: string
      body: string
      url?: string
      kind?: string
      snoozeCount?: number
      rutinaId?: number
    }>
  }) => Promise<{ scheduled?: number }>
  cancel: (opts: { ids: number[] }) => Promise<void>
  /** C34 · Cancela persistidas excepto ids (+ Pomodoro/snoozes siempre). */
  cancelAllExcept?: (opts: { ids?: number[]; id?: number }) => Promise<{ cancelled?: number }>
  /** C34 · Conteo del store persistente nativo. */
  getScheduledCount?: () => Promise<{ value: number }>
  canScheduleExact?: () => Promise<{ value: boolean }>
  openExactAlarmSettings?: () => Promise<void>
  openFullScreenIntentSettings?: () => Promise<void>
  openOverlaySettings?: () => Promise<void>
  getPermissionStatus?: () => Promise<NativePermissionStatus>
  /** Foreground service + end alarm (sobrevive swipe/force-kill en OEM agresivos). */
  armTimer?: (opts: {
    id: number
    at: number
    title: string
    body: string
    endTitle: string
    endBody: string
    kind?: string
    url?: string
  }) => Promise<{ armed?: boolean }>
  disarmTimer?: (opts: { id?: number; ids?: number[] }) => Promise<void>
  isIgnoringBatteryOptimizations?: () => Promise<{ value: boolean }>
  requestIgnoreBatteryOptimizations?: () => Promise<void>
  openAppSettings?: () => Promise<void>
  openAutoStartSettings?: () => Promise<void>
}

type CapacitorBridge = {
  isNativePlatform?: () => boolean
  registerPlugin?: <T = unknown>(name: string) => T
  nativePromise?: (
    plugin: string,
    method: string,
    options?: Record<string, unknown>,
  ) => Promise<unknown>
  nativeCallback?: (
    plugin: string,
    method: string,
    options: Record<string, unknown> | null,
    callback: (data: unknown, error?: unknown) => void,
  ) => string | null
  Plugins?: {
    LocalNotifications?: LocalNotificationsPlugin
    BloomoraAlarm?: BloomoraAlarmPlugin
  }
}

function getCapacitor(): CapacitorBridge | null {
  if (typeof window === 'undefined') return null
  return (window as unknown as { Capacitor?: CapacitorBridge }).Capacitor ?? null
}

/** Proxy vía nativePromise cuando no hay registerPlugin. */
function createNativePromisePlugin(
  cap: CapacitorBridge,
): LocalNotificationsPlugin {
  const call = (method: string, options: Record<string, unknown> = {}) =>
    cap.nativePromise!('LocalNotifications', method, options) as Promise<never>

  return {
    checkPermissions: () => call('checkPermissions'),
    requestPermissions: () => call('requestPermissions'),
    createChannel: (opts) => call('createChannel', opts as never),
    deleteChannel: (opts) => call('deleteChannel', opts as never),
    schedule: (opts) =>
      call('schedule', {
        notifications: opts.notifications.map((n) => ({
          ...n,
          schedule: {
            ...n.schedule,
            at: n.schedule.at.toISOString(),
          },
        })),
      }),
    cancel: (opts) => call('cancel', opts as never),
    getPending: () => call('getPending'),
    checkExactNotificationSetting: () => call('checkExactNotificationSetting'),
    changeExactNotificationSetting: () =>
      call('changeExactNotificationSetting'),
    addListener: (event, cb) => {
      if (!cap.nativeCallback) {
        return Promise.resolve({ remove: () => undefined })
      }
      const callbackId = cap.nativeCallback(
        'LocalNotifications',
        'addListener',
        { eventName: event },
        (data) => {
          cb(data as never)
        },
      )
      return Promise.resolve({
        remove: () => {
          void cap.nativePromise?.('LocalNotifications', 'removeListener', {
            eventName: event,
            callbackId,
          })
        },
      })
    },
  }
}

function getPlugin(): LocalNotificationsPlugin | null {
  // Si Capacitor aún no cargó, NO cachear null (evita quedar muerto toda la sesión).
  if (cachedPlugin) return cachedPlugin
  const cap = getCapacitor()
  if (!cap) return null
  if (typeof cap.isNativePlatform === 'function' && !cap.isNativePlatform()) {
    return null
  }

  if (cap.Plugins?.LocalNotifications) {
    cachedPlugin = cap.Plugins.LocalNotifications
    return cachedPlugin
  }

  if (typeof cap.registerPlugin === 'function') {
    try {
      cachedPlugin = cap.registerPlugin<LocalNotificationsPlugin>('LocalNotifications')
      return cachedPlugin
    } catch (err) {
      console.warn('[bloomora-native] registerPlugin LocalNotifications', err)
    }
  }

  if (typeof cap.nativePromise === 'function') {
    cachedPlugin = createNativePromisePlugin(cap)
    return cachedPlugin
  }

  return null
}

export function isNativeNotificationsAvailable(): boolean {
  return isBloomoraNativeApp() && !!getPlugin()
}

function getAlarmPlugin(): BloomoraAlarmPlugin | null {
  if (cachedAlarmPlugin) return cachedAlarmPlugin
  const cap = getCapacitor()
  if (!cap) return null
  if (typeof cap.isNativePlatform === 'function' && !cap.isNativePlatform()) {
    return null
  }
  if (cap.Plugins?.BloomoraAlarm) {
    cachedAlarmPlugin = cap.Plugins.BloomoraAlarm
    return cachedAlarmPlugin
  }
  if (typeof cap.registerPlugin === 'function') {
    try {
      cachedAlarmPlugin = cap.registerPlugin<BloomoraAlarmPlugin>('BloomoraAlarm')
      return cachedAlarmPlugin
    } catch (err) {
      console.warn('[bloomora-native] registerPlugin BloomoraAlarm', err)
    }
  }
  if (typeof cap.nativePromise === 'function') {
    cachedAlarmPlugin = {
      schedule: (opts) =>
        cap.nativePromise!('BloomoraAlarm', 'schedule', opts as never) as Promise<{
          scheduled?: number
        }>,
      cancel: (opts) =>
        cap.nativePromise!('BloomoraAlarm', 'cancel', opts as never) as Promise<void>,
      cancelAllExcept: (opts) =>
        cap.nativePromise!('BloomoraAlarm', 'cancelAllExcept', opts as never) as Promise<{
          cancelled?: number
        }>,
      getScheduledCount: () =>
        cap.nativePromise!('BloomoraAlarm', 'getScheduledCount') as Promise<{ value: number }>,
      canScheduleExact: () =>
        cap.nativePromise!('BloomoraAlarm', 'canScheduleExact') as Promise<{
          value: boolean
        }>,
      openExactAlarmSettings: () =>
        cap.nativePromise!('BloomoraAlarm', 'openExactAlarmSettings') as Promise<void>,
      openFullScreenIntentSettings: () =>
        cap.nativePromise!(
          'BloomoraAlarm',
          'openFullScreenIntentSettings',
        ) as Promise<void>,
      openOverlaySettings: () =>
        cap.nativePromise!('BloomoraAlarm', 'openOverlaySettings') as Promise<void>,
      getPermissionStatus: () =>
        cap.nativePromise!(
          'BloomoraAlarm',
          'getPermissionStatus',
        ) as Promise<NativePermissionStatus>,
      armTimer: (opts) =>
        cap.nativePromise!('BloomoraAlarm', 'armTimer', opts as never) as Promise<{
          armed?: boolean
        }>,
      disarmTimer: (opts) =>
        cap.nativePromise!('BloomoraAlarm', 'disarmTimer', opts as never) as Promise<void>,
      isIgnoringBatteryOptimizations: () =>
        cap.nativePromise!('BloomoraAlarm', 'isIgnoringBatteryOptimizations') as Promise<{
          value: boolean
        }>,
      requestIgnoreBatteryOptimizations: () =>
        cap.nativePromise!(
          'BloomoraAlarm',
          'requestIgnoreBatteryOptimizations',
        ) as Promise<void>,
      openAppSettings: () =>
        cap.nativePromise!('BloomoraAlarm', 'openAppSettings') as Promise<void>,
      openAutoStartSettings: () =>
        cap.nativePromise!('BloomoraAlarm', 'openAutoStartSettings') as Promise<void>,
    }
    return cachedAlarmPlugin
  }
  return null
}

async function scheduleDeskClockAlarms(
  group: NativePushGroup | 'test',
  items: Array<{
    id: number
    title: string
    body: string
    at: number
    url?: string
    kind?: string
    snoozeCount?: number
    rutinaId?: number
  }>,
): Promise<void> {
  if (!NATIVE_ALARM_GROUPS.has(group)) return
  const alarm = getAlarmPlugin()
  if (!alarm) {
    console.warn('[bloomora-native] BloomoraAlarm plugin ausente')
    return
  }
  try {
    const exact = await alarm.canScheduleExact?.()
    if (exact && exact.value === false) {
      console.info('[bloomora-native] sin permiso exact alarm; intentando igual')
    }
  } catch {
    /* opcional */
  }

  // Pomodoro: servicio en primer plano + alarma final (anti force-stop Infinix/XOS).
  if (group === 'pomodoro' && typeof alarm.armTimer === 'function') {
    const item = items[0]
    if (!item) return
    try {
      await alarm.disarmTimer?.({ ids: items.map((i) => i.id) })
      await alarm.armTimer({
        id: item.id,
        at: item.at,
        title: 'Pomodoro en curso',
        body: 'Bloomora sigue contando aunque cierres la app',
        endTitle: item.title.slice(0, 120),
        endBody: item.body.slice(0, 240),
        kind: 'pomodoro',
        url: item.url ?? '/app/pomodoro',
      })
      console.info(`[bloomora-native] TimerService armado (${group}) id=${item.id}`)
      return
    } catch (err) {
      console.warn('[bloomora-native] armTimer falló; fallback AlarmManager', err)
    }
  }

  try {
    const result = await alarm.schedule({
      alarms: items.map((item) => ({
        id: item.id,
        at: item.at,
        title: item.title.slice(0, 120),
        body: item.body.slice(0, 240),
        url: item.url ?? '/app',
        kind: item.kind ?? group,
        snoozeCount: item.snoozeCount ?? 0,
        rutinaId: item.rutinaId,
      })),
    })
    console.info(
      `[bloomora-native] AlarmManager ${result?.scheduled ?? items.length} (${group})`,
    )
  } catch (err) {
    console.warn('[bloomora-native] AlarmManager schedule falló', err)
  }
}

async function cancelDeskClockAlarms(
  ids: number[],
  opts?: { stopTimerService?: boolean },
): Promise<void> {
  const alarm = getAlarmPlugin()
  if (!alarm) return
  try {
    // Solo Pomodoro usa el FGS; no detenerlo al reprogramar agenda/metas.
    if (opts?.stopTimerService && typeof alarm.disarmTimer === 'function') {
      try {
        await alarm.disarmTimer({ ids })
        return
      } catch {
        /* Adaptador Kiki: sin TimerService; cancelar AlarmManager abajo. */
      }
    }
    if (!ids.length) return
    await alarm.cancel({ ids })
  } catch (err) {
    console.warn('[bloomora-native] AlarmManager cancel falló', err)
  }
}

async function requestDisplayPermission(
  plugin: LocalNotificationsPlugin,
): Promise<boolean> {
  let status = await plugin.checkPermissions()
  if (
    status.display === 'prompt' ||
    status.display === 'prompt-with-rationale'
  ) {
    status = await plugin.requestPermissions()
  }
  return status.display === 'granted'
}

async function ensureChannels(plugin: LocalNotificationsPlugin): Promise<void> {
  // Borrar canales rotos (sound=raw/default inexistente).
  for (const id of LEGACY_CHANNELS) {
    try {
      await plugin.deleteChannel?.({ id })
    } catch {
      /* puede no existir */
    }
  }

  const base = {
    importance: 5 as const,
    visibility: 1 as const,
    vibration: true,
    lights: true,
    lightColor: '#C2417A',
    // Sin `sound`: Android usa el tono del sistema. No inventar raw/default.
  }

  try {
    await plugin.createChannel({
      id: CHANNEL_ALERTS,
      name: 'Avisos de Bloomora',
      description: 'Agenda, timers y recordatorios',
      ...base,
    })
  } catch (err) {
    console.warn('[bloomora-native] canal avisos no creado', err)
  }
  try {
    await plugin.createChannel({
      id: CHANNEL_ALARMS,
      name: 'Alarmas de Bloomora',
      description: 'Recordatorios de metas y rutinas',
      ...base,
    })
  } catch (err) {
    console.warn('[bloomora-native] canal alarmas no creado', err)
  }
}

export function invalidateNativeNotificationsReady(): void {
  readyPromise = null
}

async function liveDisplayGranted(
  plugin: LocalNotificationsPlugin,
): Promise<boolean | null> {
  try {
    const status = await plugin.checkPermissions()
    return status.display === 'granted'
  } catch {
    return null
  }
}

/** Crea canales Android y pide permiso de notificaciones. */
export function ensureNativeNotificationsReady(): Promise<boolean> {
  if (!isBloomoraNativeApp()) return Promise.resolve(false)
  const plugin = getPlugin()
  if (!plugin) return Promise.resolve(false)

  if (!readyPromise) {
    readyPromise = (async () => {
      try {
        await ensureChannels(plugin)
        const granted = await requestDisplayPermission(plugin)
        if (granted) {
          try {
            const exact = await plugin.checkExactNotificationSetting?.()
            if (exact && exact.exact_alarm !== 'granted') {
              console.info('[bloomora-native] alarmas exactas no concedidas')
            }
          } catch {
            /* API opcional */
          }
          return true
        }
        readyPromise = null
        return false
      } catch (err) {
        console.warn('[bloomora-native] permiso no concedido', err)
        readyPromise = null
        return false
      }
    })()
  }
  return readyPromise.then(async (cached) => {
    const live = await liveDisplayGranted(plugin)
    if (live === false) {
      readyPromise = null
      return false
    }
    if (live === true) return true
    return cached
  })
}

/** Abre Ajustes de Android para permitir alarmas exactas. */
export async function openExactAlarmSettings(): Promise<void> {
  if (!isBloomoraNativeApp()) return
  try {
    await getAlarmPlugin()?.openExactAlarmSettings?.()
  } catch {
    /* el usuario puede cancelar */
  }
  try {
    await getPlugin()?.changeExactNotificationSetting?.()
  } catch {
    /* el usuario puede cancelar */
  }
}

/**
 * Abre Ajustes para permitir notificaciones a pantalla completa
 * (necesaria para que la alarma se sobreponga con la app cerrada / pantalla bloqueada).
 */
export async function openFullScreenIntentSettings(): Promise<void> {
  if (!isBloomoraNativeApp()) return
  try {
    await getAlarmPlugin()?.openFullScreenIntentSettings?.()
  } catch {
    /* el usuario puede cancelar */
  }
}

/** Permisos que hacen llegar los avisos con la app cerrada (true = OK o no aplica). */
export async function getNativeAlarmHealth(): Promise<{
  exact: boolean
  battery: boolean
  overlay: boolean
  fullScreenIntent: boolean
  notifications: boolean
}> {
  const status = await getNativePermissionStatus()
  return {
    exact: status.exactAlarms,
    battery: status.battery,
    overlay: status.overlay,
    fullScreenIntent: status.fullScreenIntent,
    notifications: status.notifications,
  }
}

/** Estado completo de permisos nativos (C28). */
export async function getNativePermissionStatus(): Promise<NativePermissionStatus> {
  const fallback: NativePermissionStatus = {
    notifications: true,
    exactAlarms: true,
    fullScreenIntent: true,
    overlay: true,
    battery: true,
  }
  if (!isBloomoraNativeApp()) return fallback

  let notificationsLive: boolean | null = null
  try {
    const plugin = getPlugin()
    if (plugin) notificationsLive = await liveDisplayGranted(plugin)
  } catch {
    /* opcional */
  }

  try {
    const r = await getAlarmPlugin()?.getPermissionStatus?.()
    if (r) {
      return {
        notifications:
          notificationsLive ?? r.notifications !== false,
        exactAlarms: r.exactAlarms !== false,
        fullScreenIntent: r.fullScreenIntent !== false,
        overlay: r.overlay !== false,
        battery: r.battery !== false,
      }
    }
  } catch {
    /* APK anterior */
  }
  // Fallback a métodos sueltos de APKs previas.
  const health = { ...fallback }
  if (notificationsLive === false) health.notifications = false
  try {
    const r = await getAlarmPlugin()?.canScheduleExact?.()
    if (r && r.value === false) health.exactAlarms = false
  } catch {
    /* opcional */
  }
  try {
    const r = await getAlarmPlugin()?.isIgnoringBatteryOptimizations?.()
    if (r && r.value === false) health.battery = false
  } catch {
    /* opcional */
  }
  return health
}

function emitNativeNotificationsReady(): void {
  try {
    window.dispatchEvent(new Event(NATIVE_NOTIFICATIONS_READY_EVENT))
  } catch {
    /* ignore */
  }
}

/** Relee permisos al volver de Ajustes y reprograma avisos/alarmas activos. */
export async function refreshNativeNotificationsAfterResume(): Promise<NativePermissionStatus> {
  invalidateNativeNotificationsReady()
  const status = await getNativePermissionStatus()
  if (status.notifications) {
    await rescheduleAllNativeGroups()
  } else {
    emitNativeNotificationsReady()
  }
  return status
}

/** Reprograma todos los grupos que se intentaron agendar (aunque faltara permiso). */
export async function rescheduleAllNativeGroups(): Promise<void> {
  if (!isBloomoraNativeApp()) return
  invalidateNativeNotificationsReady()
  const ready = await ensureNativeNotificationsReady()
  emitNativeNotificationsReady()
  if (!ready) return
  const snapshot = [...lastNativeGroupItems.entries()]
  for (const [group, items] of snapshot) {
    await scheduleNativeGroup(group, items)
  }
}

/** Abre Ajustes de "Mostrar sobre otras apps". */
export async function openOverlaySettings(): Promise<void> {
  if (!isBloomoraNativeApp()) return
  try {
    await getAlarmPlugin()?.openOverlaySettings?.()
  } catch {
    /* el usuario puede cancelar */
  }
}

/** Pide a Android quitar la optimización de batería para Bloomora. */
export async function openBatteryOptimizationSettings(): Promise<void> {
  if (!isBloomoraNativeApp()) return
  try {
    await getAlarmPlugin()?.requestIgnoreBatteryOptimizations?.()
  } catch {
    /* el usuario puede cancelar */
  }
}

/** Abre la ficha de Bloomora en Ajustes (inicio automático, batería, notificaciones). */
export async function openNativeAppSettings(): Promise<void> {
  if (!isBloomoraNativeApp()) return
  try {
    await getAlarmPlugin()?.openAppSettings?.()
  } catch {
    /* el usuario puede cancelar */
  }
}

/** Abre la pantalla de Inicio automático del fabricante (Infinix, Xiaomi, etc.). */
export async function openAutoStartSettings(): Promise<void> {
  if (!isBloomoraNativeApp()) return
  try {
    await getAlarmPlugin()?.openAutoStartSettings?.()
  } catch {
    /* el usuario puede cancelar */
  }
}

function channelForGroup(group: NativePushGroup | 'test'): string {
  return group === 'goals-alarm' ||
    group === 'rutinas' ||
    group === 'pomodoro' ||
    group === 'test'
    ? CHANNEL_ALARMS
    : CHANNEL_ALERTS
}

function extraFromItem(
  group: NativePushGroup | 'test',
  item: { tag?: string; url?: string },
): NativeNotificationExtra {
  const extra: NativeNotificationExtra = {
    kind: group,
    tag: item.tag,
    url: item.url ?? '/app',
  }
  // tag: bloomora-goal-alarm-${goal.id}-${YYYY-MM-DD}
  if (item.tag?.startsWith('bloomora-goal-alarm-')) {
    const rest = item.tag.slice('bloomora-goal-alarm-'.length)
    const dayIdx = rest.search(/\d{4}-\d{2}-\d{2}$/)
    if (dayIdx > 1) extra.goalId = rest.slice(0, dayIdx - 1)
  }
  // tag: bloomora-rutina-${id}-before|same|after|intra-...
  if (item.tag?.startsWith('bloomora-rutina-')) {
    const m = /^bloomora-rutina-(\d+)-/.exec(item.tag)
    if (m) extra.rutinaId = m[1]
  }
  return extra
}

function toNativeNotification(
  group: NativePushGroup | 'test',
  item: {
    id: number
    title: string
    body: string
    at: number
    tag?: string
    url?: string
  },
): ScheduledNotification {
  return {
    id: item.id,
    title: item.title.slice(0, 120),
    body: item.body.slice(0, 240),
    channelId: channelForGroup(group),
    // Capacitor parsea at con formato UTC ISO (yyyy-MM-dd'T'HH:mm:ss.SSS'Z').
    schedule: { at: new Date(item.at), allowWhileIdle: true },
    extra: extraFromItem(group, item),
    // Aviso pequeño fiable en bandeja (app cerrada). Sin ongoing: algunos OEM lo ocultan.
    ongoing: false,
    autoCancel: true,
    foreground: true,
  }
}

/** C20 · ids de los avisos nativos de agenda (AlarmManager), para poder cancelarlos al reprogramar. */
const AGENDA_IDS_KEY = 'bloomora-agenda-native-ids'
/** C28 · ids AlarmManager-only (sin LocalNotification duplicada). */
const GOALS_ALARM_IDS_KEY = 'bloomora-goals-alarm-native-ids'
const TABATA_IDS_KEY = 'bloomora-tabata-native-ids'
const GOALS_SAD_IDS_KEY = 'bloomora-goals-sad-native-ids'
const RUTINAS_REMINDER_IDS_KEY = 'bloomora-rutinas-reminder-native-ids'
const TEST_ALARM_IDS_KEY = 'bloomora-test-native-ids'
/** Prefijo nativo de pospuestos; el motor Java usa bloomora-snooze:<id>. */
const NATIVE_SNOOZE_ID_PREFIX = 'bloomora-snooze:'
const IMMINENT_ALARM_MS = 8_000

type StoredNativeAlarm = { id: number; at: number }

function parseStoredNativeAlarms(parsed: unknown): StoredNativeAlarm[] {
  if (!Array.isArray(parsed)) return []
  const out: StoredNativeAlarm[] = []
  for (const item of parsed) {
    if (typeof item === 'number' && Number.isFinite(item) && item > 0) {
      out.push({ id: item, at: 0 })
      continue
    }
    if (item && typeof item === 'object') {
      const rec = item as { id?: unknown; at?: unknown }
      const id = Number(rec.id)
      if (!Number.isFinite(id) || id <= 0) continue
      const at = Number(rec.at)
      out.push({ id, at: Number.isFinite(at) ? at : 0 })
    }
  }
  return out
}

function readStoredNativeAlarms(key: string): StoredNativeAlarm[] {
  try {
    const raw = window.localStorage.getItem(key)
    const parsed: unknown = raw ? JSON.parse(raw) : []
    return parseStoredNativeAlarms(parsed)
  } catch {
    return []
  }
}

function readStoredNativeIds(key: string): number[] {
  return readStoredNativeAlarms(key).map((a) => a.id)
}

function writeStoredNativeIds(key: string, ids: number[]): void {
  try {
    window.localStorage.setItem(key, JSON.stringify(ids))
  } catch {
    /* sin storage */
  }
}

function writeStoredNativeAlarms(key: string, alarms: StoredNativeAlarm[]): void {
  try {
    window.localStorage.setItem(key, JSON.stringify(alarms))
  } catch {
    /* sin storage */
  }
}

function isImminentAlarm(at: number, now = Date.now()): boolean {
  if (!(at > 0)) return false
  return at - now <= IMMINENT_ALARM_MS && at >= now - 2_000
}

function isProtectedSnoozeNativeId(id: number): boolean {
  return (
    id >= RUTINA_ALARM_SNOOZE_BASE && id < RUTINA_ALARM_SNOOZE_BASE + 299_999
  )
}

function collectActiveStoredNativeIds(): number[] {
  return [
    ...new Set([
      POMODORO_ALARM_ID,
      ...readAgendaNativeIds(),
      ...readGoalsAlarmNativeIds(),
      ...readTabataNativeIds(),
      ...readGoalsSadNativeIds(),
      ...readRutinasReminderNativeIds(),
      ...readRutinaAlarmPlannedIds(),
      ...readKnownAlarmRutinaIds().map(rutinaAlarmSnoozeId),
      ...readTestAlarmNativeIds(),
    ]),
  ]
}

async function cancelStaleNativeAlarms(
  prev: StoredNativeAlarm[],
  nextIds: Set<number>,
): Promise<void> {
  const now = Date.now()
  const stale = prev
    .filter((p) => {
      if (nextIds.has(p.id)) return false
      if (isProtectedSnoozeNativeId(p.id)) return false
      if (isImminentAlarm(p.at, now)) return false
      return true
    })
    .map((p) => p.id)
  if (stale.length) await cancelDeskClockAlarms(stale)
}

function mergeKeptImminent(
  prev: StoredNativeAlarm[],
  next: StoredNativeAlarm[],
): StoredNativeAlarm[] {
  const nextIds = new Set(next.map((a) => a.id))
  const kept = prev.filter((p) => !nextIds.has(p.id) && isImminentAlarm(p.at))
  return [...next, ...kept]
}

function readAgendaNativeIds(): number[] {
  return readStoredNativeIds(AGENDA_IDS_KEY)
}

function writeAgendaNativeIds(ids: number[]): void {
  writeStoredNativeIds(AGENDA_IDS_KEY, ids)
}

function writeAgendaNativeAlarms(alarms: StoredNativeAlarm[]): void {
  writeStoredNativeAlarms(AGENDA_IDS_KEY, alarms)
}

function readGoalsAlarmNativeIds(): number[] {
  return readStoredNativeIds(GOALS_ALARM_IDS_KEY)
}

function writeGoalsAlarmNativeIds(ids: number[]): void {
  writeStoredNativeIds(GOALS_ALARM_IDS_KEY, ids)
}

function writeGoalsAlarmNativeAlarms(alarms: StoredNativeAlarm[]): void {
  writeStoredNativeAlarms(GOALS_ALARM_IDS_KEY, alarms)
}

function readTabataNativeIds(): number[] {
  return readStoredNativeIds(TABATA_IDS_KEY)
}

function writeTabataNativeIds(ids: number[]): void {
  writeStoredNativeIds(TABATA_IDS_KEY, ids)
}

function writeTabataNativeAlarms(alarms: StoredNativeAlarm[]): void {
  writeStoredNativeAlarms(TABATA_IDS_KEY, alarms)
}

function readGoalsSadNativeIds(): number[] {
  return readStoredNativeIds(GOALS_SAD_IDS_KEY)
}

function writeGoalsSadNativeIds(ids: number[]): void {
  writeStoredNativeIds(GOALS_SAD_IDS_KEY, ids)
}

function writeGoalsSadNativeAlarms(alarms: StoredNativeAlarm[]): void {
  writeStoredNativeAlarms(GOALS_SAD_IDS_KEY, alarms)
}

function readRutinasReminderNativeIds(): number[] {
  return readStoredNativeIds(RUTINAS_REMINDER_IDS_KEY)
}

function writeRutinasReminderNativeIds(ids: number[]): void {
  writeStoredNativeIds(RUTINAS_REMINDER_IDS_KEY, ids)
}

function writeRutinasReminderNativeAlarms(alarms: StoredNativeAlarm[]): void {
  writeStoredNativeAlarms(RUTINAS_REMINDER_IDS_KEY, alarms)
}

function readTestAlarmNativeIds(): number[] {
  return readStoredNativeIds(TEST_ALARM_IDS_KEY)
}

function writeTestAlarmNativeIds(ids: number[]): void {
  writeStoredNativeIds(TEST_ALARM_IDS_KEY, ids)
}

function enqueue(group: string, task: () => Promise<void>): Promise<void> {
  const prev = queues.get(group) ?? Promise.resolve()
  const next = prev.then(task).catch((err) => {
    console.warn('[bloomora-native]', err)
  })
  queues.set(group, next)
  return next
}

/** C34 · Id estable por grupo+tag (reemplaza el salt temporal que creaba huérfanas). */
function stableNativeId(
  group: NativePushGroup | 'test',
  tag: string | undefined,
  fallbackKey: string,
  used: Set<number>,
): number {
  const base = ID_BASE[group]
  const key = tag && tag.trim() ? tag : fallbackKey
  let h = 0
  for (let i = 0; i < key.length; i += 1) {
    h = (Math.imul(h, 31) + key.charCodeAt(i)) | 0
  }
  let id = base + (Math.abs(h) % ID_SPAN)
  let n = 0
  while (used.has(id) && n < ID_SPAN) {
    n += 1
    id = base + ((Math.abs(h) + n) % ID_SPAN)
  }
  used.add(id)
  return id
}

/** C34 · Una vez por arranque: cancela solo huérfanas que no pertenecen a grupos guardados. */
let orphanSweepPromise: Promise<void> | null = null

async function ensureOrphanAlarmSweep(): Promise<void> {
  if (orphanSweepPromise) return orphanSweepPromise
  orphanSweepPromise = (async () => {
    const alarm = getAlarmPlugin()
    if (!alarm?.cancelAllExcept) {
      console.info('[bloomora-native] C34 sweep: cancelAllExcept ausente')
      return
    }
    try {
      const keep = collectActiveStoredNativeIds()
      const result = await alarm.cancelAllExcept({ ids: keep })
      console.info(
        `[bloomora-native] C34 orphan sweep cancelled=${result?.cancelled ?? '?'} keep=${keep.length} snooze=${NATIVE_SNOOZE_ID_PREFIX}`,
      )
    } catch (err) {
      console.warn('[bloomora-native] C34 orphan sweep falló', err)
    }
  })()
  return orphanSweepPromise
}

async function nativeScheduledCount(): Promise<number> {
  try {
    const alarm = getAlarmPlugin()
    const r = await alarm?.getScheduledCount?.()
    return typeof r?.value === 'number' && Number.isFinite(r.value) ? r.value : 0
  } catch {
    return 0
  }
}

async function pendingIdsForGroup(
  plugin: LocalNotificationsPlugin,
  group: NativePushGroup,
): Promise<number[]> {
  const base = ID_BASE[group]
  const { notifications } = await plugin.getPending()
  return notifications
    .map((n) => Number(n.id))
    .filter((id) => id >= base && id < base + ID_SPAN)
}

/** Reemplaza avisos locales del grupo (Capacitor LocalNotifications). */
export function scheduleNativeGroup(
  group: NativePushGroup,
  items: NativePushItem[],
): Promise<void> {
  if (!isBloomoraNativeApp()) return Promise.resolve()
  return enqueue(group, async () => {
    await ensureOrphanAlarmSweep()

    const plugin = getPlugin()
    if (!plugin) {
      console.warn('[bloomora-native] schedule: sin plugin LocalNotifications')
      return
    }

    lastNativeGroupItems.set(group, items)

    const now = Date.now()
    const groupMax = GROUP_MAX_ITEMS[group] ?? 40
    const sorted = items
      .filter((i) => i.sendAt > now + 1000)
      .sort((a, b) => a.sendAt - b.sendAt)
    // C34 · Rutinas: priorizar rutina-alarm dentro del tope del grupo.
    const upcoming =
      group === 'rutinas'
        ? [
            ...sorted.filter((i) => i.kind === 'rutina-alarm'),
            ...sorted.filter((i) => i.kind !== 'rutina-alarm'),
          ].slice(0, groupMax)
        : sorted.slice(0, groupMax)

    // Lista vacía: en agenda (ya cargada) significa "no quedan tareas" → cancelar sus avisos.
    // Los demás grupos conservan lo existente (evita borrar alarmas en una carrera de carga).
    if (upcoming.length === 0) {
      if (group === 'agenda') {
        try {
          const staleIds = await pendingIdsForGroup(plugin, group)
          if (staleIds.length) {
            await plugin.cancel({ notifications: staleIds.map((id) => ({ id })) })
          }
          const prev = readStoredNativeAlarms(AGENDA_IDS_KEY)
          await cancelStaleNativeAlarms(prev, new Set())
          writeAgendaNativeAlarms(mergeKeptImminent(prev, []))
        } catch (err) {
          console.warn('[bloomora-native] cancel agenda vacía', err)
        }
      }
      if (group === 'rutinas') {
        const prevPlanned = readRutinaAlarmPlannedAlarms()
        const prevReminders = readStoredNativeAlarms(RUTINAS_REMINDER_IDS_KEY)
        await cancelStaleNativeAlarms(prevPlanned, new Set())
        await cancelStaleNativeAlarms(prevReminders, new Set())
        writeRutinaAlarmPlannedAlarms(mergeKeptImminent(prevPlanned, []))
        writeRutinasReminderNativeAlarms(mergeKeptImminent(prevReminders, []))
      }
      if (group === 'goals-alarm') {
        const prev = readStoredNativeAlarms(GOALS_ALARM_IDS_KEY)
        await cancelStaleNativeAlarms(prev, new Set())
        writeGoalsAlarmNativeAlarms(mergeKeptImminent(prev, []))
      }
      if (group === 'tabata') {
        const prev = readStoredNativeAlarms(TABATA_IDS_KEY)
        await cancelStaleNativeAlarms(prev, new Set())
        writeTabataNativeAlarms(mergeKeptImminent(prev, []))
      }
      if (group === 'goals-sad') {
        const prev = readStoredNativeAlarms(GOALS_SAD_IDS_KEY)
        await cancelStaleNativeAlarms(prev, new Set())
        writeGoalsSadNativeAlarms(mergeKeptImminent(prev, []))
      }
      return
    }

    if (!(await ensureNativeNotificationsReady())) {
      console.warn('[bloomora-native] schedule: sin permiso de notificaciones')
      return
    }

    try {
      const oldIds = await pendingIdsForGroup(plugin, group)
      if (oldIds.length) {
        await plugin.cancel({ notifications: oldIds.map((id) => ({ id })) })
      }
    } catch (err) {
      console.warn('[bloomora-native] cancel previos', err)
    }

    // Pomodoro: UN solo aviso nativo (setAlarmClock + servicio del temporizador), id fijo.
    if (group === 'pomodoro') {
      const first = upcoming[0]!
      await scheduleDeskClockAlarms('pomodoro', [
        {
          id: POMODORO_ALARM_ID,
          title: first.title,
          body: first.body,
          at: first.sendAt,
          url: first.url ?? '/app/pomodoro',
          kind: 'pomodoro',
        },
      ])
      return
    }

    // C21 · Separar alarmas de rutina (solo AlarmManager, ids deterministas) del resto.
    const alarmOnly =
      group === 'rutinas'
        ? upcoming.filter((i) => i.kind === 'rutina-alarm')
        : []
    const regularUpcoming =
      group === 'rutinas'
        ? upcoming.filter((i) => i.kind !== 'rutina-alarm')
        : upcoming

    if (group === 'rutinas') {
      // Reprogramación diferencial: no tocar snoozes (prefijo nativo / rango JS) ni alarmas inminentes.
      const usedPlanned = new Set<number>()
      const plannedAlarms = alarmOnly.map((item) => {
        const rutinaId = rutinaIdFromAlarmTag(item.tag) ?? 0
        const dayMatch = item.tag?.match(/(\d{4}-\d{2}-\d{2})$/)
        const dayKey = dayMatch?.[1] ?? toDayKeyFallback(item.sendAt)
        const id =
          rutinaId > 0
            ? rutinaAlarmPlannedId(rutinaId, dayKey, usedPlanned)
            : (() => {
                let fallback =
                  RUTINA_ALARM_PLANNED_BASE +
                  (Math.floor(item.sendAt / 1000) % RUTINA_ALARM_PLANNED_SPAN)
                let n = 0
                while (usedPlanned.has(fallback) && n < RUTINA_ALARM_PLANNED_SPAN) {
                  n += 1
                  fallback =
                    RUTINA_ALARM_PLANNED_BASE +
                    ((Math.floor(item.sendAt / 1000) + n) % RUTINA_ALARM_PLANNED_SPAN)
                }
                usedPlanned.add(fallback)
                return fallback
              })()
        return {
          id,
          title: item.title,
          body: item.body,
          at: item.sendAt,
          url: item.url ?? '/app/routines',
          kind: 'rutina-alarm',
          snoozeCount: 0,
          rutinaId: rutinaId > 0 ? rutinaId : undefined,
        }
      })
      const nextPlannedIds = new Set(plannedAlarms.map((p) => p.id))
      await cancelStaleNativeAlarms(readRutinaAlarmPlannedAlarms(), nextPlannedIds)
      writeRutinaAlarmPlannedAlarms(
        mergeKeptImminent(
          readRutinaAlarmPlannedAlarms(),
          plannedAlarms.map((p) => ({ id: p.id, at: p.at })),
        ),
      )
      if (plannedAlarms.length) {
        const known = new Set(readKnownAlarmRutinaIds())
        for (const a of plannedAlarms) {
          if (a.rutinaId) known.add(a.rutinaId)
        }
        writeKnownAlarmRutinaIds([...known])
        await scheduleDeskClockAlarms('rutinas', plannedAlarms)
      }
    }

    if (regularUpcoming.length === 0) {
      if (group === 'rutinas') {
        const prevReminders = readStoredNativeAlarms(RUTINAS_REMINDER_IDS_KEY)
        await cancelStaleNativeAlarms(prevReminders, new Set())
        writeRutinasReminderNativeAlarms(mergeKeptImminent(prevReminders, []))
        return
      }
    }

    const usedIds = new Set<number>()
    const planned = regularUpcoming.map((item, index) => ({
      id: stableNativeId(
        group,
        item.tag,
        `${group}-${index}-${item.sendAt}`,
        usedIds,
      ),
      title: item.title,
      body: item.body,
      at: item.sendAt,
      tag: item.tag,
      url: item.url,
      kind: item.kind,
    }))
    // C20 · Agenda: solo AlarmManager nativo (exacto aun con el celular dormido) y aviso normal con sonido.
    // Sin LocalNotifications para no duplicar ni retrasar.
    if (group === 'agenda') {
      const nextIds = new Set(planned.map((p) => p.id))
      await cancelStaleNativeAlarms(readStoredNativeAlarms(AGENDA_IDS_KEY), nextIds)
      writeAgendaNativeAlarms(
        mergeKeptImminent(
          readStoredNativeAlarms(AGENDA_IDS_KEY),
          planned.map((p) => ({ id: p.id, at: p.at })),
        ),
      )
      await scheduleDeskClockAlarms(
        'agenda',
        planned.map((p) => ({
          ...p,
          kind: 'agenda',
        })),
      )
      return
    }

    // C28 · rutinas (recordatorios), goals-alarm y test: SOLO AlarmManager (sin LocalNotification).
    if (group === 'rutinas') {
      const nextIds = new Set(planned.map((p) => p.id))
      await cancelStaleNativeAlarms(
        readStoredNativeAlarms(RUTINAS_REMINDER_IDS_KEY),
        nextIds,
      )
      writeRutinasReminderNativeAlarms(
        mergeKeptImminent(
          readStoredNativeAlarms(RUTINAS_REMINDER_IDS_KEY),
          planned.map((p) => ({ id: p.id, at: p.at })),
        ),
      )
      await scheduleDeskClockAlarms(
        'rutinas',
        planned.map((p) => ({
          ...p,
          url: p.url ?? '/app/routines',
          kind: p.kind ?? 'rutinas',
        })),
      )
      return
    }
    if (group === 'goals-alarm') {
      const nextIds = new Set(planned.map((p) => p.id))
      await cancelStaleNativeAlarms(
        readStoredNativeAlarms(GOALS_ALARM_IDS_KEY),
        nextIds,
      )
      writeGoalsAlarmNativeAlarms(
        mergeKeptImminent(
          readStoredNativeAlarms(GOALS_ALARM_IDS_KEY),
          planned.map((p) => ({ id: p.id, at: p.at })),
        ),
      )
      await scheduleDeskClockAlarms(
        'goals-alarm',
        planned.map((p) => ({
          ...p,
          url: p.url ?? '/app',
          kind: 'goals-alarm',
        })),
      )
      return
    }
    if (group === 'tabata') {
      const nextIds = new Set(planned.map((p) => p.id))
      await cancelStaleNativeAlarms(readStoredNativeAlarms(TABATA_IDS_KEY), nextIds)
      writeTabataNativeAlarms(
        mergeKeptImminent(
          readStoredNativeAlarms(TABATA_IDS_KEY),
          planned.map((p) => ({ id: p.id, at: p.at })),
        ),
      )
      await scheduleDeskClockAlarms(
        'tabata',
        planned.map((p) => ({
          ...p,
          url: p.url ?? '/app',
          kind: 'tabata',
        })),
      )
      return
    }
    if (group === 'goals-sad') {
      const nextIds = new Set(planned.map((p) => p.id))
      await cancelStaleNativeAlarms(
        readStoredNativeAlarms(GOALS_SAD_IDS_KEY),
        nextIds,
      )
      writeGoalsSadNativeAlarms(
        mergeKeptImminent(
          readStoredNativeAlarms(GOALS_SAD_IDS_KEY),
          planned.map((p) => ({ id: p.id, at: p.at })),
        ),
      )
      await scheduleDeskClockAlarms(
        'goals-sad',
        planned.map((p) => ({
          ...p,
          url: p.url ?? '/app',
          kind: 'goals-sad',
        })),
      )
      return
    }

    if (planned.length === 0) return

    // C34 · LocalNotifications de grupos que no salieron por AlarmManager.
    let lnPlanned = planned
    try {
      const nativeCount = await nativeScheduledCount()
      const room = Math.max(0, GLOBAL_ALARM_CAP - nativeCount)
      if (room <= 0) {
        console.warn(
          `[bloomora-native] C34 tope global; no programar LocalNotifications (${group})`,
        )
        return
      }
      if (lnPlanned.length > room) {
        console.info(
          `[bloomora-native] C34 recorte LocalNotifications ${lnPlanned.length}→${room} (${group})`,
        )
        lnPlanned = lnPlanned.slice(0, room)
      }
    } catch (err) {
      console.warn('[bloomora-native] C34 getScheduledCount', err)
    }

    try {
      await plugin.schedule({
        notifications: lnPlanned.map((item) => toNativeNotification(group, item)),
      })
      console.info(
        `[bloomora-native] programados ${lnPlanned.length} avisos (${group})`,
      )
    } catch (err) {
      console.warn('[bloomora-native] schedule falló', err)
    }
  })
}

function toDayKeyFallback(ms: number): string {
  const d = new Date(ms)
  const y = d.getFullYear()
  const mo = String(d.getMonth() + 1).padStart(2, '0')
  const day = String(d.getDate()).padStart(2, '0')
  return `${y}-${mo}-${day}`
}

export function cancelNativeGroup(group: NativePushGroup): Promise<void> {
  if (!isBloomoraNativeApp()) return Promise.resolve()
  return enqueue(group, async () => {
    const plugin = getPlugin()
    if (!plugin) return
    const ids = await pendingIdsForGroup(plugin, group)
    if (ids.length) {
      await plugin.cancel({ notifications: ids.map((id) => ({ id })) })
    }
    const agendaIds = group === 'agenda' ? readAgendaNativeIds() : []
    if (group === 'agenda') writeAgendaNativeIds([])
    const goalsAlarmIds = group === 'goals-alarm' ? readGoalsAlarmNativeIds() : []
    if (group === 'goals-alarm') writeGoalsAlarmNativeIds([])
    const tabataIds = group === 'tabata' ? readTabataNativeIds() : []
    if (group === 'tabata') writeTabataNativeIds([])
    const goalsSadIds = group === 'goals-sad' ? readGoalsSadNativeIds() : []
    if (group === 'goals-sad') writeGoalsSadNativeIds([])
    const rutinaAlarmIds =
      group === 'rutinas'
        ? [
            ...readRutinaAlarmPlannedIds(),
            ...readRutinasReminderNativeIds(),
            ...readKnownAlarmRutinaIds().map(rutinaAlarmSnoozeId),
          ]
        : []
    if (group === 'rutinas') {
      writeRutinaAlarmPlannedIds([])
      writeRutinasReminderNativeIds([])
      writeKnownAlarmRutinaIds([])
    }
    await cancelDeskClockAlarms(
      group === 'pomodoro'
        ? [...ids, POMODORO_ALARM_ID]
        : [...ids, ...agendaIds, ...goalsAlarmIds, ...rutinaAlarmIds, ...tabataIds, ...goalsSadIds],
      { stopTimerService: group === 'pomodoro' },
    )
  })
}

/** C18 · Tabata nativo (servicio en primer plano): avisos, voz y notificación fija. */
export type NativeTabataEvent = {
  at: number
  title?: string
  body?: string
  speak?: string
  block?: string
  blockEndsAt?: number
}

let tabataChain: Promise<unknown> = Promise.resolve()

export function isNativeTabataAvailable(): boolean {
  return isBloomoraNativeApp() && typeof getCapacitor()?.nativePromise === 'function'
}

export function armNativeTabata(
  events: NativeTabataEvent[],
  name: string,
  muted: boolean,
): Promise<boolean> {
  if (!isNativeTabataAvailable() || events.length === 0) return Promise.resolve(false)
  const run = tabataChain.then(async () => {
    try {
      await ensureNativeNotificationsReady()
      await getCapacitor()!.nativePromise!('BloomoraAlarm', 'armTabata', {
        events,
        name,
        muted,
      })
      return true
    } catch (err) {
      console.warn('[bloomora-native] armTabata falló', err)
      return false
    }
  })
  tabataChain = run.catch(() => undefined)
  return run
}

export function disarmNativeTabata(): void {
  if (!isNativeTabataAvailable()) return
  tabataChain = tabataChain
    .then(() => getCapacitor()!.nativePromise!('BloomoraAlarm', 'disarmTabata', {}))
    .catch(() => undefined)
}

export function setNativeTabataMuted(muted: boolean): void {
  if (!isNativeTabataAvailable()) return
  tabataChain = tabataChain
    .then(() => getCapacitor()!.nativePromise!('BloomoraAlarm', 'setTabataMuted', { muted }))
    .catch(() => undefined)
}

/** Hora (ms) en que se tocó "Terminar" en la notificación, o null. La borra al leerla. */
export async function consumeNativeTabataStop(): Promise<number | null> {
  if (!isNativeTabataAvailable()) return null
  try {
    const res = (await getCapacitor()!.nativePromise!(
      'BloomoraAlarm',
      'consumeTabataStop',
      {},
    )) as { stoppedAt?: number } | null
    return res?.stoppedAt && res.stoppedAt > 0 ? res.stoppedAt : null
  } catch {
    return null
  }
}

/** Programa un aviso de prueba en N segundos (solo AlarmManager nativo, C28). */
export async function scheduleNativeTestNotification(
  delaySec = 5,
): Promise<boolean> {
  if (!isBloomoraNativeApp()) return false
  if (!(await ensureNativeNotificationsReady())) return false
  const prev = readTestAlarmNativeIds()
  if (prev.length) await cancelDeskClockAlarms(prev)
  writeTestAlarmNativeIds([])
  // Limpia LocalNotifications viejas de pruebas anteriores (migración C28).
  try {
    const plugin = getPlugin()
    if (plugin) {
      const pending = await plugin.getPending()
      const stale = pending.notifications
        .map((n) => Number(n.id))
        .filter((id) => id >= ID_BASE.test && id < ID_BASE.test + ID_SPAN)
      if (stale.length) {
        await plugin.cancel({ notifications: stale.map((id) => ({ id })) })
      }
    }
  } catch {
    /* opcional */
  }
  const id = ID_BASE.test + (Math.floor(Date.now() / 1000) % 100_000)
  const at = Date.now() + delaySec * 1000
  writeTestAlarmNativeIds([id])
  await scheduleDeskClockAlarms('test', [
    {
      id,
      title: '¡Recuerda!',
      body: 'Prueba de alarma Bloomora',
      at,
      url: '/app',
      kind: 'test',
    },
  ])
  return true
}

type NativeNotifHandlers = {
  onReceived?: (extra: NativeNotificationExtra) => void
  onAction?: (extra: NativeNotificationExtra) => void
}

/** Escucha avisos nativos (recibido / toque) para abrir la alarma en app. */
export function addNativeNotificationListeners(
  handlers: NativeNotifHandlers,
): () => void {
  if (!isBloomoraNativeApp()) return () => undefined
  const plugin = getPlugin()
  if (!plugin?.addListener) return () => undefined

  const removals: Array<() => void> = []
  let cancelled = false

  void (async () => {
    try {
      const received = await plugin.addListener?.(
        'localNotificationReceived',
        (ev) => {
          const extra = ev.notification?.extra ?? {}
          handlers.onReceived?.(extra)
        },
      )
      if (!cancelled && received) {
        removals.push(() => {
          void received.remove()
        })
      }
    } catch (err) {
      console.warn('[bloomora-native] listener received', err)
    }
    try {
      const action = await plugin.addListener?.(
        'localNotificationActionPerformed',
        (ev) => {
          const extra = ev.notification?.extra ?? {}
          handlers.onAction?.(extra)
        },
      )
      if (!cancelled && action) {
        removals.push(() => {
          void action.remove()
        })
      }
    } catch (err) {
      console.warn('[bloomora-native] listener action', err)
    }
  })()

  return () => {
    cancelled = true
    for (const remove of removals) remove()
  }
}
