import { useEffect, useRef, useState } from 'react'
import { isBloomoraNativeApp } from '@/lib/nativePlatform'
import { ensureNativeNotificationsReady } from '@/lib/push/nativeNotifications'

/**
 * En APK: al entrar pide permiso de notificaciones Android (LocalNotifications)
 * y deja el canal listo para agenda / timers / metas.
 */
export function NativeNotificationsHost() {
  const asked = useRef(false)
  const [denied, setDenied] = useState(false)

  useEffect(() => {
    if (!isBloomoraNativeApp() || asked.current) return
    asked.current = true
    void ensureNativeNotificationsReady().then((granted) => {
      setDenied(!granted)
    })
  }, [])

  if (!isBloomoraNativeApp() || !denied) return null

  return (
    <div className="fixed inset-x-0 bottom-[calc(4.5rem+env(safe-area-inset-bottom))] z-[60] px-3 md:bottom-6">
      <div className="mx-auto flex max-w-md items-start gap-3 rounded-2xl border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] p-3 shadow-[0_10px_28px_rgba(91,74,140,0.16)]">
        <div className="min-w-0 flex-1">
          <p className="text-sm font-bold text-bloomora-deep">
            Activa las notificaciones
          </p>
          <p className="mt-1 text-xs leading-relaxed text-bloomora-text-muted">
            Sin permiso, Bloomora no puede avisarte de la agenda ni de tus metas.
            Ábrelo en Ajustes del celular.
          </p>
          <button
            type="button"
            className="mt-2 text-xs font-bold text-bloomora-violet underline-offset-2 hover:underline"
            onClick={() => {
              void ensureNativeNotificationsReady().then((granted) => {
                setDenied(!granted)
              })
            }}
          >
            Reintentar permiso
          </button>
        </div>
        <button
          type="button"
          aria-label="Cerrar"
          className="shrink-0 rounded-full px-2 py-1 text-sm font-bold text-bloomora-text-muted"
          onClick={() => setDenied(false)}
        >
          ✕
        </button>
      </div>
    </div>
  )
}
