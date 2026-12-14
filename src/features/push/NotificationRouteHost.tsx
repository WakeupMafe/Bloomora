import { useEffect } from 'react'
import { useNavigate } from 'react-router-dom'
import { isBloomoraNativeApp } from '@/lib/nativePlatform'
import { addNativeNotificationListeners } from '@/lib/push/nativeNotifications'

type ListenerHandle = { remove: () => void | Promise<void> }
type UrlOpenEvent = { url?: string }
type AppUrlCapacitor = {
  addListener?: (
    plugin: string,
    event: string,
    cb: (data: UrlOpenEvent) => void,
  ) => ListenerHandle
  Plugins?: {
    App?: {
      addListener?: (
        event: string,
        cb: (data: UrlOpenEvent) => void,
      ) => ListenerHandle | Promise<ListenerHandle>
    }
  }
}

/** bloomora://open/app/pomodoro → /app/pomodoro (solo rutas internas /app). */
function pathFromDeepLink(raw: string | undefined): string | null {
  if (!raw) return null
  const match = /^bloomora:\/\/open(\/app[^\s]*)$/.exec(raw.trim())
  return match ? match[1] : null
}

function safeAppPath(url: string | undefined): string | null {
  if (!url || !url.startsWith('/app')) return null
  return url
}

/**
 * APK: al tocar una notificación (LocalNotifications o alarma nativa) navega a su ruta.
 * Montado primero en AppLayout para recibir el toque retenido del arranque en frío.
 */
export function NotificationRouteHost() {
  const navigate = useNavigate()

  useEffect(() => {
    if (!isBloomoraNativeApp()) return
    const go = (path: string | null) => {
      if (path) navigate(path)
    }
    const removeLocal = addNativeNotificationListeners({
      onAction: (extra) => go(safeAppPath(extra.url)),
    })

    const cap = (window as unknown as { Capacitor?: AppUrlCapacitor }).Capacitor
    let handle: ListenerHandle | null = null
    let cancelled = false
    const onUrl = (data: UrlOpenEvent) => go(pathFromDeepLink(data?.url))
    try {
      const res =
        cap?.Plugins?.App?.addListener?.('appUrlOpen', onUrl) ??
        cap?.addListener?.('App', 'appUrlOpen', onUrl)
      void Promise.resolve(res).then((h) => {
        if (!h) return
        if (cancelled) void h.remove()
        else handle = h
      })
    } catch (err) {
      console.warn('[bloomora-native] appUrlOpen', err)
    }

    return () => {
      cancelled = true
      removeLocal()
      if (handle) void handle.remove()
    }
  }, [navigate])

  return null
}
