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

const CHANNEL_ALERTS = 'bloomora-alerts'
const CHANNEL_ALARMS = 'bloomora-alarms'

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
const MAX_ITEMS = 150

const queues = new Map<string, Promise<void>>()
let readyPromise: Promise<boolean> | null = null

function getPlugin(): LocalNotificationsPlugin | null {
  if (typeof window === 'undefined') return null
  const cap = (
    window as unknown as {
      Capacitor?: {
        isNativePlatform?: () => boolean
        Plugins?: { LocalNotifications?: LocalNotificationsPlugin }
      }
    }
  ).Capacitor
  if (!cap) return null
  if (typeof cap.isNativePlatform === 'function' && !cap.isNativePlatform()) {
    return null
  }
  return cap.Plugins?.LocalNotifications ?? null
}

export function isNativeNotificationsAvailable(): boolean {
  return isBloomoraNativeApp() && !!getPlugin()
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
  try {
    await plugin.createChannel({
      id: CHANNEL_ALERTS,
      name: 'Avisos de Bloomora',
      description: 'Agenda, timers y recordatorios',
      importance: 5,
      visibility: 1,
      vibration: true,
      lights: true,
      lightColor: '#C2417A',
    })
  } catch (err) {
    console.warn('[bloomora-native] canal avisos no creado', err)
  }
  try {
    await plugin.createChannel({
      id: CHANNEL_ALARMS,
      name: 'Alarmas de Bloomora',
      description: 'Recordatorios de metas y rutinas (tipo alarma)',
      importance: 5,
      visibility: 1,
      vibration: true,
      lights: true,
      lightColor: '#C2417A',
      sound: 'default',
    })
  } catch (err) {
    console.warn('[bloomora-native] canal alarmas no creado', err)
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
  return readyPromise
}

/** Abre Ajustes de Android para permitir alarmas exactas. */
export async function openExactAlarmSettings(): Promise<void> {
  if (!isBloomoraNativeApp()) return
  try {
    await getPlugin()?.changeExactNotificationSetting?.()
  } catch {
    /* el usuario puede cancelar */
  }
}

function channelForGroup(group: NativePushGroup | 'test'): string {
  return group === 'goals-alarm' || group === 'rutinas' || group === 'test'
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
  // tag: bloomora-rutina-${id}-...
  if (item.tag?.startsWith('bloomora-rutina-')) {
    const parts = item.tag.split('-')
    if (parts.length >= 3) extra.rutinaId = parts[2]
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
    schedule: { at: new Date(item.at), allowWhileIdle: true },
    extra: extraFromItem(group, item),
    sound: 'default',
  }
}

function enqueue(group: string, task: () => Promise<void>): Promise<void> {
  const prev = queues.get(group) ?? Promise.resolve()
  const next = prev.then(task).catch((err) => {
    console.warn('[bloomora-native]', err)
  })
  queues.set(group, next)
  return next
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
    const plugin = getPlugin()
    if (!plugin) return

    const oldIds = await pendingIdsForGroup(plugin, group)
    if (oldIds.length) {
      await plugin.cancel({ notifications: oldIds.map((id) => ({ id })) })
    }

    const now = Date.now()
    const upcoming = items
      .filter((i) => i.sendAt > now + 1000)
      .sort((a, b) => a.sendAt - b.sendAt)
      .slice(0, MAX_ITEMS)
    if (upcoming.length === 0) return
    if (!(await ensureNativeNotificationsReady())) return

    const base = ID_BASE[group]
    const salt = Math.floor(now / 1000) % 10_000
    await plugin.schedule({
      notifications: upcoming.map((item, index) =>
        toNativeNotification(group, {
          id: base + ((salt * MAX_ITEMS + index) % ID_SPAN),
          title: item.title,
          body: item.body,
          at: item.sendAt,
          tag: item.tag,
          url: item.url,
        }),
      ),
    })
  })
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
  })
}

/** Programa un aviso de prueba en N segundos (canal alarmas). */
export async function scheduleNativeTestNotification(
  delaySec = 5,
): Promise<boolean> {
  if (!isBloomoraNativeApp()) return false
  if (!(await ensureNativeNotificationsReady())) return false
  const plugin = getPlugin()
  if (!plugin) return false
  await plugin.schedule({
    notifications: [
      toNativeNotification('test', {
        id: ID_BASE.test + (Math.floor(Date.now() / 1000) % 100_000),
        title: 'Bloomora',
        body: 'Aviso nativo de prueba: ¡las notificaciones funcionan! 🔔',
        at: Date.now() + delaySec * 1000,
        tag: 'bloomora-test',
      }),
    ],
  })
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
