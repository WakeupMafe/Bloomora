import { useCallback, useEffect, useRef, useState } from 'react'

const CHECK_EVERY_MS = 10 * 60 * 1000
const DISMISS_KEY = 'bloomora:dismissed-build-id'

function readDismissedId(): string | null {
  try {
    return sessionStorage.getItem(DISMISS_KEY)
  } catch {
    return null
  }
}

function writeDismissedId(id: string): void {
  try {
    sessionStorage.setItem(DISMISS_KEY, id)
  } catch {
    /* ignore */
  }
}

async function fetchRemoteBuildId(
  signal?: AbortSignal,
): Promise<string | null> {
  try {
    const res = await fetch(`/version.json?t=${Date.now()}`, {
      cache: 'no-store',
      signal,
    })
    if (!res.ok) return null
    const data: unknown = await res.json()
    if (
      !data ||
      typeof data !== 'object' ||
      !('buildId' in data) ||
      typeof (data as { buildId: unknown }).buildId !== 'string'
    ) {
      return null
    }
    const id = (data as { buildId: string }).buildId.trim()
    return id || null
  } catch {
    return null
  }
}

export function useAppUpdate() {
  const [updateAvailable, setUpdateAvailable] = useState(false)
  const remoteIdRef = useRef<string | null>(null)
  const inFlightRef = useRef(false)

  const check = useCallback(async (signal?: AbortSignal) => {
    if (inFlightRef.current) return
    inFlightRef.current = true
    try {
      const remoteId = await fetchRemoteBuildId(signal)
      if (!remoteId || remoteId === __APP_BUILD_ID__) return
      remoteIdRef.current = remoteId
      if (readDismissedId() === remoteId) return
      setUpdateAvailable(true)
    } finally {
      inFlightRef.current = false
    }
  }, [])

  useEffect(() => {
    const ac = new AbortController()
    void check(ac.signal)

    const onVisible = () => {
      if (document.visibilityState === 'visible') void check()
    }
    const onFocus = () => {
      void check()
    }

    document.addEventListener('visibilitychange', onVisible)
    window.addEventListener('focus', onFocus)
    const intervalId = window.setInterval(() => {
      void check()
    }, CHECK_EVERY_MS)

    return () => {
      ac.abort()
      document.removeEventListener('visibilitychange', onVisible)
      window.removeEventListener('focus', onFocus)
      window.clearInterval(intervalId)
    }
  }, [check])

  const dismiss = useCallback(() => {
    if (remoteIdRef.current) writeDismissedId(remoteIdRef.current)
    setUpdateAvailable(false)
  }, [])

  const reload = useCallback(() => {
    window.location.reload()
  }, [])

  return { updateAvailable, dismiss, reload }
}
