import { useCallback, useEffect, useLayoutEffect, useRef, useState } from 'react'
import {
  loadPomodoroSettings,
  phaseDurationMs,
  phaseLabel,
  savePomodoroSettings,
  type PomodoroPhase,
  type PomodoroSettings,
} from '@/features/pomodoro/pomodoroSettings'
import { buildPomodoroPushItems } from '@/features/pomodoro/pomodoroPush'
import { isBloomoraNativeApp } from '@/lib/nativePlatform'
import {
  cancelPushGroup,
  enableBloomoraPush,
  schedulePushGroup,
} from '@/lib/push/bloomoraPush'
import { addNativeNotificationListeners } from '@/lib/push/nativeNotifications'
import {
  notifyPomodoroComplete,
  playPomodoroAlarm,
  requestPomodoroNotificationPermission,
  stopPomodoroAlarm,
  unlockPomodoroAlarm,
} from '@/utils/pomodoroAlarmSound'

export type PomodoroStatus = 'idle' | 'running' | 'paused' | 'alarm'

export type PomodoroTimerController = ReturnType<typeof usePomodoroTimer>

const SESSION_KEY = 'bloomora:pomodoroSession'

type PersistedSession = {
  phase: PomodoroPhase
  status: Exclude<PomodoroStatus, 'idle'>
  endsAt: number | null
  remainingMs: number
  completedFocusSessions: number
}

function loadSession(): PersistedSession | null {
  try {
    const raw = localStorage.getItem(SESSION_KEY)
    if (!raw) return null
    return JSON.parse(raw) as PersistedSession
  } catch {
    return null
  }
}

function saveSession(session: PersistedSession | null): void {
  try {
    if (!session) localStorage.removeItem(SESSION_KEY)
    else localStorage.setItem(SESSION_KEY, JSON.stringify(session))
  } catch {
    /* ignore */
  }
}

function schedulePhaseEnd(phase: PomodoroPhase, endsAt: number): void {
  void enableBloomoraPush()
  void schedulePushGroup('pomodoro', buildPomodoroPushItems(phase, endsAt))
}

function cancelPhaseEnd(): void {
  void cancelPushGroup('pomodoro')
}

export function usePomodoroTimer() {
  const restored = useRef(false)
  const [settings, setSettings] = useState<PomodoroSettings>(() =>
    loadPomodoroSettings(),
  )
  const [phase, setPhase] = useState<PomodoroPhase>('focus')
  const [status, setStatus] = useState<PomodoroStatus>('idle')
  const [endsAt, setEndsAt] = useState<number | null>(null)
  const [remainingMs, setRemainingMs] = useState(() =>
    phaseDurationMs('focus', loadPomodoroSettings()),
  )
  const [completedFocusSessions, setCompletedFocusSessions] = useState(0)

  const settingsRef = useRef(settings)
  const phaseRef = useRef(phase)
  const statusRef = useRef(status)
  const endsAtRef = useRef(endsAt)
  const alarmFiredRef = useRef(false)
  const remainingMsRef = useRef(remainingMs)
  const completedFocusSessionsRef = useRef(completedFocusSessions)
  const ownedSessionRef = useRef(false)

  useLayoutEffect(() => {
    settingsRef.current = settings
    remainingMsRef.current = remainingMs
    phaseRef.current = phase
    statusRef.current = status
    endsAtRef.current = endsAt
    completedFocusSessionsRef.current = completedFocusSessions
  }, [settings, remainingMs, phase, status, endsAt, completedFocusSessions])

  // Restaurar sesión (p. ej. tras matar la app) y rearmar el aviso nativo si sigue corriendo.
  useEffect(() => {
    if (restored.current) return
    restored.current = true
    const saved = loadSession()
    if (!saved) return

    setPhase(saved.phase)
    setCompletedFocusSessions(saved.completedFocusSessions)

    if (saved.status === 'running' && saved.endsAt != null) {
      const left = saved.endsAt - Date.now()
      if (left <= 0) {
        ownedSessionRef.current = true
        alarmFiredRef.current = true
        setEndsAt(null)
        setRemainingMs(0)
        setStatus('alarm')
        if (!isBloomoraNativeApp()) void playPomodoroAlarm()
        return
      }
      ownedSessionRef.current = true
      alarmFiredRef.current = false
      setEndsAt(saved.endsAt)
      setRemainingMs(left)
      setStatus('running')
      schedulePhaseEnd(saved.phase, saved.endsAt)
      return
    }

    if (saved.status === 'paused') {
      ownedSessionRef.current = true
      setEndsAt(null)
      setRemainingMs(Math.max(0, saved.remainingMs))
      setStatus('paused')
      return
    }

    if (saved.status === 'alarm') {
      ownedSessionRef.current = true
      alarmFiredRef.current = true
      setEndsAt(null)
      setRemainingMs(0)
      setStatus('alarm')
      void playPomodoroAlarm()
    }
  }, [])

  // Persistir para sobrevivir a proceso matado / WebView reiniciado.
  // Solo la instancia que inició/posee la sesión puede borrarla al volver a idle
  // (evita que WorkspaceToolsHost idle pise la sesión de /app/pomodoro).
  useEffect(() => {
    if (status === 'idle') {
      if (ownedSessionRef.current) {
        ownedSessionRef.current = false
        saveSession(null)
      }
      return
    }
    ownedSessionRef.current = true
    saveSession({
      phase,
      status,
      endsAt,
      remainingMs,
      completedFocusSessions,
    })
  }, [phase, status, endsAt, remainingMs, completedFocusSessions])

  const updateSettings = useCallback((patch: Partial<PomodoroSettings>) => {
    const next = { ...settingsRef.current, ...patch }
    settingsRef.current = next
    savePomodoroSettings(next)
    setSettings(next)
    if (statusRef.current === 'paused') {
      const maxMs = phaseDurationMs(phaseRef.current, next)
      if (remainingMsRef.current > maxMs) {
        remainingMsRef.current = maxMs
        setRemainingMs(maxMs)
      }
    }
  }, [])

  const syncRemainingFromPhase = useCallback(
    (p: PomodoroPhase, s: PomodoroSettings) => {
      const ms = phaseDurationMs(p, s)
      setRemainingMs(ms)
      return ms
    },
    [],
  )

  const fireAlarm = useCallback(() => {
    if (alarmFiredRef.current) return
    alarmFiredRef.current = true
    const native = isBloomoraNativeApp()
    // En la APK el aviso de fin lo entrega Android (AlarmManager). Si el JS llega
    // primero y lo cancela, se pierde la notificación: solo cancelar en web.
    if (!native) cancelPhaseEnd()
    setStatus('alarm')
    setRemainingMs(0)
    setEndsAt(null)
    const p = phaseRef.current
    // En la APK con la app en segundo plano suena la notificación del sistema.
    if (!native || document.visibilityState === 'visible') void playPomodoroAlarm()
    notifyPomodoroComplete({
      title:
        p === 'focus'
          ? '¡Bloque de trabajo terminado! 🍅'
          : `${phaseLabel(p)} terminado`,
      body:
        p === 'focus'
          ? 'Has completado tu sesión de concentración. ¡Es momento de descansar!'
          : 'Descanso listo. Toca la app para continuar.',
    })
  }, [])

  const tick = useCallback(() => {
    if (statusRef.current !== 'running' || endsAtRef.current == null) return
    const left = endsAtRef.current - Date.now()
    if (left <= 0) {
      fireAlarm()
      return
    }
    setRemainingMs(left)
  }, [fireAlarm])

  useEffect(() => {
    tick()
    const id = window.setInterval(tick, 250)
    return () => window.clearInterval(id)
  }, [tick, status, endsAt])

  useEffect(() => {
    if (status === 'idle') {
      syncRemainingFromPhase(phase, settings)
    }
  }, [
    phase,
    settings.focusMin,
    settings.shortBreakMin,
    settings.longBreakMin,
    status,
    settings,
    syncRemainingFromPhase,
  ])

  useEffect(() => {
    const onWake = () => tick()
    document.addEventListener('visibilitychange', onWake)
    window.addEventListener('focus', onWake)
    return () => {
      document.removeEventListener('visibilitychange', onWake)
      window.removeEventListener('focus', onWake)
    }
  }, [tick])

  // Si la notificación nativa llega con la app viva (o al abrirla), entrar en alarma.
  useEffect(() => {
    if (!isBloomoraNativeApp()) return
    return addNativeNotificationListeners({
      onReceived: (extra) => {
        if (extra?.kind !== 'pomodoro') return
        if (
          statusRef.current === 'running' ||
          statusRef.current === 'paused' ||
          statusRef.current === 'idle'
        ) {
          fireAlarm()
        }
      },
      onAction: (extra) => {
        if (extra?.kind !== 'pomodoro') return
        if (statusRef.current !== 'alarm') fireAlarm()
      },
    })
  }, [fireAlarm])

  const start = useCallback(async () => {
    unlockPomodoroAlarm()
    void enableBloomoraPush()
    await requestPomodoroNotificationPermission()

    const s = settingsRef.current
    const p = phaseRef.current
    const duration =
      statusRef.current === 'paused'
        ? remainingMsRef.current > 0
          ? remainingMsRef.current
          : phaseDurationMs(p, s)
        : phaseDurationMs(p, s)

    alarmFiredRef.current = false
    stopPomodoroAlarm()
    const nextEndsAt = Date.now() + duration
    setEndsAt(nextEndsAt)
    setRemainingMs(duration)
    setStatus('running')
    schedulePhaseEnd(p, nextEndsAt)
  }, [])

  const pause = useCallback(() => {
    if (statusRef.current !== 'running' || endsAtRef.current == null) return
    cancelPhaseEnd()
    const left = Math.max(0, endsAtRef.current - Date.now())
    setRemainingMs(left)
    setEndsAt(null)
    setStatus('paused')
  }, [])

  const reset = useCallback(() => {
    cancelPhaseEnd()
    stopPomodoroAlarm()
    alarmFiredRef.current = false
    setEndsAt(null)
    setStatus('idle')
    syncRemainingFromPhase(phaseRef.current, settingsRef.current)
  }, [syncRemainingFromPhase])

  const stopAlarm = useCallback(() => {
    cancelPhaseEnd()
    stopPomodoroAlarm()
    alarmFiredRef.current = false
    setStatus('idle')
    setEndsAt(null)

    const s = settingsRef.current
    const p = phaseRef.current
    let nextPhase: PomodoroPhase = 'focus'

    if (p === 'focus') {
      const sessions = completedFocusSessionsRef.current + 1
      setCompletedFocusSessions(sessions)
      nextPhase =
        sessions > 0 && sessions % s.longBreakEvery === 0
          ? 'longBreak'
          : 'shortBreak'
      if (s.autoStartBreaks) {
        setPhase(nextPhase)
        const dur = phaseDurationMs(nextPhase, s)
        const nextEndsAt = Date.now() + dur
        setRemainingMs(dur)
        alarmFiredRef.current = false
        setEndsAt(nextEndsAt)
        setStatus('running')
        schedulePhaseEnd(nextPhase, nextEndsAt)
        return
      }
    } else if (s.autoStartFocus) {
      nextPhase = 'focus'
      setPhase(nextPhase)
      const dur = phaseDurationMs('focus', s)
      const nextEndsAt = Date.now() + dur
      setRemainingMs(dur)
      alarmFiredRef.current = false
      setEndsAt(nextEndsAt)
      setStatus('running')
      schedulePhaseEnd(nextPhase, nextEndsAt)
      return
    }

    setPhase(nextPhase)
    syncRemainingFromPhase(nextPhase, s)
  }, [syncRemainingFromPhase])

  const selectPhase = useCallback(
    (p: PomodoroPhase) => {
      if (statusRef.current === 'running' || statusRef.current === 'alarm') return
      cancelPhaseEnd()
      stopPomodoroAlarm()
      alarmFiredRef.current = false
      setPhase(p)
      setStatus('idle')
      setEndsAt(null)
      syncRemainingFromPhase(p, settingsRef.current)
    },
    [syncRemainingFromPhase],
  )

  const skipToNext = useCallback(() => {
    cancelPhaseEnd()
    stopPomodoroAlarm()
    alarmFiredRef.current = false
    setEndsAt(null)
    setStatus('idle')

    const s = settingsRef.current
    let next: PomodoroPhase = 'focus'
    if (phaseRef.current === 'focus') {
      const sessions = completedFocusSessionsRef.current + 1
      setCompletedFocusSessions(sessions)
      next =
        sessions > 0 && sessions % s.longBreakEvery === 0
          ? 'longBreak'
          : 'shortBreak'
    }
    setPhase(next)
    syncRemainingFromPhase(next, s)
  }, [syncRemainingFromPhase])

  const totalMs = phaseDurationMs(phase, settings)
  const progress =
    totalMs > 0 ? Math.min(1, Math.max(0, 1 - remainingMs / totalMs)) : 0

  return {
    phase,
    status,
    remainingMs,
    progress,
    settings,
    completedFocusSessions,
    updateSettings,
    start,
    pause,
    reset,
    stopAlarm,
    selectPhase,
    skipToNext,
  }
}
