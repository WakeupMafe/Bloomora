type NativeCapacitor = {
  isNativePlatform?: () => boolean
  nativePromise?: (
    plugin: string,
    method: string,
    options?: Record<string, unknown>,
  ) => Promise<unknown>
}

/** True solo dentro del WebView de la app Android (Capacitor). */
export function isBloomoraNativeApp(): boolean {
  if (typeof window === 'undefined') return false
  const cap = (window as unknown as { Capacitor?: NativeCapacitor }).Capacitor
  if (!cap || typeof cap.nativePromise !== 'function') return false
  if (typeof cap.isNativePlatform === 'function' && !cap.isNativePlatform()) {
    return false
  }
  return true
}
