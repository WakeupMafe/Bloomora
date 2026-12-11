/* Bloomora · Service worker de avisos (Web Push). Sin caché ni fetch handler. */

self.addEventListener('install', () => {
  self.skipWaiting()
})

self.addEventListener('activate', (event) => {
  event.waitUntil(self.clients.claim())
})

const IS_IOS =
  /iPad|iPhone|iPod/.test(self.navigator.userAgent) ||
  (self.navigator.platform === 'MacIntel' && self.navigator.maxTouchPoints > 1)

self.addEventListener('push', (event) => {
  let data = {}
  try {
    data = event.data ? event.data.json() : {}
  } catch {
    data = { body: event.data ? event.data.text() : '' }
  }

  event.waitUntil(
    (async () => {
      const list = await self.clients.matchAll({ type: 'window', includeUncontrolled: true })
      const visible = list.some((c) => c.visibilityState === 'visible')

      // App abierta y visible: ya suenan los pitidos internos → no duplicar.
      // En iOS siempre hay que mostrar el aviso (si no, Safari revoca la suscripción).
      if (visible && !IS_IOS) {
        list.forEach((c) => c.postMessage({ type: 'bloomora-push', data }))
        return
      }

      const isSad = String(data.tag || '').startsWith('bloomora-goal-sad')
      await self.registration.showNotification(data.title || 'Bloomora', {
        body: data.body || '',
        tag: data.tag || 'bloomora',
        renotify: true,
        requireInteraction: data.requireInteraction !== false,
        vibrate: data.vibrate || [200, 100, 200, 100, 300],
        icon: isSad ? '/bloomy-triste-192.webp' : '/bloomora_favicon_192.png',
        badge: '/bloomora_favicon_192.png',
        silent: false,
        timestamp: Date.now(),
        data: { url: data.url || '/app' },
      })
    })(),
  )
})

self.addEventListener('notificationclick', (event) => {
  event.notification.close()
  const url = (event.notification.data && event.notification.data.url) || '/app'
  event.waitUntil(
    (async () => {
      const list = await self.clients.matchAll({ type: 'window', includeUncontrolled: true })
      for (const c of list) {
        if ('focus' in c) {
          await c.focus()
          return
        }
      }
      if (self.clients.openWindow) await self.clients.openWindow(url)
    })(),
  )
})
