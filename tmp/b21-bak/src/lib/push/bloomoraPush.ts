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

/** Reemplaza todos los avisos pendientes del grupo en ESTE dispositivo. */
export function schedulePushGroup(group: PushGroup, items: PushItem[]): Promise<void> {
  if (isBloomoraNativeApp()) {
    return scheduleNativeGroup(group, items)
  }
  return enqueue(group, async () => {
    const cedula = getStoredCedula()
    const sb = getSupabaseBrowserClient()
    if (!cedula || !sb) return
    const sub = await getActiveSubscription()
    if (!sub) return
    const now = Date.now()
    const payload = items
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
    const { error } = await sb.rpc('push_schedule_replace', {
      p_cedula: cedula,
      p_endpoint: sub.endpoint,
      p_group_key: group,
      p_items: payload,
    })
    if (error) console.warn('[bloomora-push] no se programaron avisos', error.message)
  })
}

/** Cancela los avisos pendientes del grupo en ESTE dispositivo. */
export function cancelPushGroup(group: PushGroup): Promise<void> {
  if (isBloomoraNativeApp()) {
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
