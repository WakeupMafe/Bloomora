import { isBloomoraNativeApp } from '@/lib/nativePlatform'
import {
  cancelNativeGroup,
  ensureNativeNotificationsReady,
  scheduleNativeGroup,
} from '@/lib/push/nativeNotifications'
import { getStoredCedula } from '@/lib/userPhone'
import { getSupabaseBrowserClient } from '@/services/supabase/client'

/** Grupo de avisos: al reprogramar un grupo se cancelan sus avisos pendientes. */
export type PushGroup =
  | 'tabata'
  | 'pomodoro'
  | 'agenda'
  | 'goals-sad'
  | 'goals-alarm'
  | 'rutinas'

export type PushItem = {
  /** Epoch ms en que debe sonar el aviso. */
  sendAt: number
  title: string
  body: string
  tag?: string
  url?: string
  /** Tipo nativo (p. ej. 'rutina-alarm'); si falta, se usa el grupo. */
  kind?: string
}

const SW_URL = '/bloomora-sw.js'
const VAPID_PUBLIC_KEY = (import.meta.env.VITE_VAPID_PUBLIC_KEY ?? '').trim()
const MAX_ITEMS = 200

let registrationPromise: Promise<ServiceWorkerRegistration | null> | null = null
let enablePromise: Promise<PushSubscription | null> | null = null
let savedEndpoint: string | null = null
const queues = new Map<string, Promise<void>>()

/** Grupos que se comparten entre PC y celular; tabata y pomodoro son de cada dispositivo. */
const SHARED_GROUPS = new Set<PushGroup>(['agenda', 'rutinas', 'goals-alarm', 'goals-sad'])
const FCM_TOKEN_KEY = 'bloomora:fcm-token'
const FCM_CHANNEL_ID = 'bloomora_push_alerts'

type SharedSync = { cedula: string; items: PushItem[] | null }

const pendingShared = new Map<PushGroup, SharedSync>()
let savedFcmKey: string | null = null
let fcmListenersPromise: Promise<void> | null = null
let fcmRegisterPromise: Promise<void> | null = null

export function isPushSupported(): boolean {
  if (isBloomoraNativeApp()) return true
  return (
    typeof window !== 'undefined' &&
    'serviceWorker' in navigator &&
    'PushManager' in window &&
    typeof Notification !== 'undefined'
  )
}

export function registerBloomoraServiceWorker(): Promise<ServiceWorkerRegistration | null> {
  if (isBloomoraNativeApp()) return Promise.resolve(null)
  if (typeof window === 'undefined' || !('serviceWorker' in navigator)) {
    return Promise.resolve(null)
  }
  if (!registrationPromise) {
    registrationPromise = navigator.serviceWorker
      .register(SW_URL, { scope: '/' })
      .then(() => navigator.serviceWorker.ready)
      .catch((err) => {
        console.warn('[bloomora-push] SW no registrado', err)
        return null
      })
  }
  return registrationPromise
}

function urlBase64ToUint8Array(base64: string): Uint8Array<ArrayBuffer> {
  const padding = '='.repeat((4 - (base64.length % 4)) % 4)
  const b64 = (base64 + padding).replace(/-/g, '+').replace(/_/g, '/')
  const raw = atob(b64)
  const out = new Uint8Array(new ArrayBuffer(raw.length))
  for (let i = 0; i < raw.length; i += 1) out[i] = raw.charCodeAt(i)
  return out
}

async function saveSubscription(sub: PushSubscription): Promise<void> {
  if (savedEndpoint === sub.endpoint) return
  const cedula = getStoredCedula()
  const sb = getSupabaseBrowserClient()
  const keys = sub.toJSON().keys
  if (!cedula || !sb || !keys?.p256dh || !keys?.auth) return
  const { error } = await sb.rpc('push_subscription_upsert', {
    p_cedula: cedula,
    p_endpoint: sub.endpoint,
    p_p256dh: keys.p256dh,
    p_auth: keys.auth,
    p_user_agent: navigator.userAgent.slice(0, 300),
  })
  if (error) {
    console.warn('[bloomora-push] no se guardó la suscripción', error.message)
    return
  }
  savedEndpoint = sub.endpoint
}

async function subscribeAndSave(): Promise<PushSubscription | null> {
  const reg = await registerBloomoraServiceWorker()
  if (!reg || !VAPID_PUBLIC_KEY) return null
  let sub = await reg.pushManager.getSubscription()
  if (!sub) {
    sub = await reg.pushManager.subscribe({
      userVisibleOnly: true,
      applicationServerKey: urlBase64ToUint8Array(VAPID_PUBLIC_KEY),
    })
  }
  await saveSubscription(sub)
  return sub
}

/**
 * Llamar DENTRO de un click (gesto del usuario), antes de cualquier await:
 * iOS solo muestra el permiso si se pide desde un gesto.
 * En APK usa Capacitor LocalNotifications (permiso Android real).
 */
export function enableBloomoraPush(): Promise<PushSubscription | null> {
  if (isBloomoraNativeApp()) {
    return ensureNativeNotificationsReady().then(() => null)
  }
  if (!isPushSupported()) return Promise.resolve(null)
  const permission =
    Notification.permission === 'default'
      ? Notification.requestPermission()
      : Promise.resolve(Notification.permission)
  enablePromise = permission
    .then((p) => (p === 'granted' ? subscribeAndSave() : null))
    .catch((err) => {
      console.warn('[bloomora-push] no se pudo activar', err)
      return null
    })
  return enablePromise
}

async function getActiveSubscription(): Promise<PushSubscription | null> {
  if (enablePromise) {
    const s = await enablePromise
    if (s) return s
  }
  if (!isPushSupported() || Notification.permission !== 'granted') return null
  return subscribeAndSave()
}

async function getExistingSubscription(): Promise<PushSubscription | null> {
  if (enablePromise) {
    const s = await enablePromise
    if (s) return s
  }
  if (!isPushSupported()) return null
  const reg = await registerBloomoraServiceWorker()
  return reg ? reg.pushManager.getSubscription() : null
}

/** Encadena llamadas por grupo para que un cancel no llegue antes que un schedule previo. */
function enqueue(group: string, task: () => Promise<void>): Promise<void> {
  const prev = queues.get(group) ?? Promise.resolve()
  const next = prev.then(task).catch((err) => {
    console.warn('[bloomora-push]', err)
  })
  queues.set(group, next)
  return next
}

function toSchedulePayload(group: PushGroup, items: PushItem[]) {
  const now = Date.now()
  return items
    .filter((i) => i.sendAt > now + 1000)
    .sort((a, b) => a.sendAt - b.sendAt)
    .slice(0, MAX_ITEMS)
    .map((i) => ({
      send_at: new Date(i.sendAt).toISOString(),
      title: i.title.slice(0, 120),
      body: i.body.slice(0, 240),
      tag: i.tag ?? `bloomora-${group}`,
      url: i.url ?? '/app',
    }))
}

function getFcmEndpoint(): string | null {
  try {
    const token = window.localStorage.getItem(FCM_TOKEN_KEY)
    return token ? `fcm:${token}` : null
  } catch {
    return null
  }
}

async function runSharedSync(group: PushGroup, job: SharedSync): Promise<void> {
  if (pendingShared.get(group) !== job) return // ya hay un cambio más nuevo
  if (getStoredCedula() !== job.cedula) {
    pendingShared.delete(group)
    return
  }
  const endpoint = getFcmEndpoint()
  const sb = getSupabaseBrowserClient()
  if (!endpoint || !sb) return
  const target = { p_cedula: job.cedula, p_endpoint: endpoint, p_group_key: group }
  const { error } = job.items
    ? await sb.rpc('push_schedule_replace', {
        ...target,
        p_items: toSchedulePayload(group, job.items),
      })
    : await sb.rpc('push_schedule_cancel', target)
  if (error) {
    console.warn('[bloomora-push] no se sincronizó el grupo', group, error.message)
    return
  }
  if (pendingShared.get(group) === job) pendingShared.delete(group)
}

/** APK: replica en Supabase los grupos compartidos (items null = cancelar). */
function syncSharedGroup(group: PushGroup, items: PushItem[] | null): void {
  const cedula = getStoredCedula()
  if (!cedula || !SHARED_GROUPS.has(group)) return
  const job: SharedSync = { cedula, items }
  pendingShared.set(group, job)
  void enqueue(group, () => runSharedSync(group, job))
}

/** Reintenta lo que no se pudo enviar (sin token FCM todavía, sin red…). */
function flushPendingShared(): void {
  for (const [group, job] of pendingShared) {
    void enqueue(group, () => runSharedSync(group, job))
  }
}

async function saveFcmToken(token: string): Promise<void> {
  try {
    window.localStorage.setItem(FCM_TOKEN_KEY, token)
  } catch {
    /* sin storage */
  }
  const cedula = getStoredCedula()
  const sb = getSupabaseBrowserClient()
  if (!cedula || !sb) return
  const endpoint = `fcm:${token}`
  const key = `${cedula}|${endpoint}`
  if (savedFcmKey !== key) {
    const { error } = await sb.rpc('push_subscription_upsert', {
      p_cedula: cedula,
      p_endpoint: endpoint,
      p_p256dh: 'fcm',
      p_auth: 'fcm',
      p_user_agent: navigator.userAgent,
    })
    if (error) {
      console.warn('[bloomora-push] no se guardó el token FCM', error.message)
      return
    }
    savedFcmKey = key
  }
  flushPendingShared()
}

/** Navega dentro de la SPA; solo acepta rutas internas /app. */
async function openPushUrl(raw: unknown): Promise<void> {
  const path = typeof raw === 'string' && /^\/app(?:[/?#]|$)/.test(raw) ? raw : '/app'
  // Import dinámico: el router importa las pantallas que usan este módulo.
  const { appRouter } = await import('@/app/router')
  await appRouter.navigate(path)
}

function ensureFcmListeners(): Promise<void> {
  if (!fcmListenersPromise) {
    fcmListenersPromise = (async () => {
      const { PushNotifications } = await import('@capacitor/push-notifications')
      await PushNotifications.addListener('registration', (token) => {
        void saveFcmToken(token.value).catch((err) => {
          console.warn('[bloomora-push] token FCM', err)
        })
      })
      await PushNotifications.addListener('registrationError', (err) => {
        console.warn('[bloomora-push] registro FCM falló', err.error)
      })
      // App en primer plano: sin banner, para no duplicar ni molestar.
      await PushNotifications.addListener('pushNotificationReceived', () => undefined)
      await PushNotifications.addListener('pushNotificationActionPerformed', (action) => {
        const data = action.notification.data as { url?: unknown } | undefined
        void openPushUrl(data?.url).catch((err) => {
          console.warn('[bloomora-push] no se abrió el aviso', err)
        })
      })
    })().catch((err) => {
      fcmListenersPromise = null
      throw err
    })
  }
  return fcmListenersPromise
}

async function runFcmRegistration(): Promise<void> {
  const cedula = getStoredCedula()
  if (!cedula) return
  const { PushNotifications } = await import('@capacitor/push-notifications')
  const { receive } = await PushNotifications.checkPermissions()
  if (receive !== 'granted') return
  await ensureFcmListeners()

  const endpoint = getFcmEndpoint()
  if (endpoint && savedFcmKey === `${cedula}|${endpoint}`) {
    flushPendingShared()
    return
  }
  await PushNotifications.createChannel({
    id: FCM_CHANNEL_ID,
    name: 'Recordatorios Bloomora',
    description: 'Tareas, rutinas y metas de todos tus dispositivos',
    importance: 4,
    visibility: 1,
    vibration: true,
    // Sin `sound`: Android usa el tono del sistema. 'default' buscaría raw/default (no existe) y quedaría mudo.
  })
  await PushNotifications.register()
}

/** APK: registra este celular en FCM y guarda su token en Supabase. No pide permisos. */
export function registerNativeFcmPush(): Promise<void> {
  if (!isBloomoraNativeApp()) return Promise.resolve()
  if (!fcmRegisterPromise) {
    fcmRegisterPromise = runFcmRegistration()
      .catch((err) => {
        console.warn('[bloomora-push] FCM no disponible', err)
      })
      .finally(() => {
        fcmRegisterPromise = null
      })
  }
  return fcmRegisterPromise
}

/**
 * Reemplaza los avisos pendientes del grupo. En APK programa las alarmas locales y,
 * si el grupo es compartido, lo replica en Supabase sin esperar a la red.
 */
export function schedulePushGroup(group: PushGroup, items: PushItem[]): Promise<void> {
  if (isBloomoraNativeApp()) {
    syncSharedGroup(group, items)
    return scheduleNativeGroup(group, items)
  }
  return enqueue(group, async () => {
    const cedula = getStoredCedula()
    const sb = getSupabaseBrowserClient()
    if (!cedula || !sb) return
    const sub = await getActiveSubscription()
    if (!sub) return
    const { error } = await sb.rpc('push_schedule_replace', {
      p_cedula: cedula,
      p_endpoint: sub.endpoint,
      p_group_key: group,
      p_items: toSchedulePayload(group, items),
    })
    if (error) console.warn('[bloomora-push] no se programaron avisos', error.message)
  })
}

/** Cancela los avisos pendientes del grupo (y su réplica en Supabase si es compartido). */
export function cancelPushGroup(group: PushGroup): Promise<void> {
  if (isBloomoraNativeApp()) {
    syncSharedGroup(group, null)
    return cancelNativeGroup(group)
  }
  return enqueue(group, async () => {
    const cedula = getStoredCedula()
    const sb = getSupabaseBrowserClient()
    if (!cedula || !sb) return
    const sub = await getExistingSubscription()
    if (!sub) return
    const { error } = await sb.rpc('push_schedule_cancel', {
      p_cedula: cedula,
      p_endpoint: sub.endpoint,
      p_group_key: group,
    })
    if (error) console.warn('[bloomora-push] no se cancelaron avisos', error.message)
  })
}
