import { useCallback, useEffect, useMemo, useRef, useState } from 'react'
import { BloomyAlarmModal } from '@/components/BloomyAlarmModal'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import { indexOccurrences, occursOn } from '@/features/rutinas/rutinaRecurrence'
import {
  SAME_DAY_NO_TIME_MIN,
  buildRutinaPushItems,
} from '@/features/rutinas/rutinaReminders'
import { useRutinaMutations, useRutinaOccurrences, useRutinas } from '@/hooks/useRutinas'
import { startGoalAlarmLoop, stopGoalAlarmLoop } from '@/lib/goalAlarmSounds'
import { isBloomoraNativeApp } from '@/lib/nativePlatform'
import { enableBloomoraPush, schedulePushGroup } from '@/lib/push/bloomoraPush'
import {
  addNativeNotificationListeners,
  cancelRutinaAlarmSnoozes,
  ensureNativeNotificationsReady,
} from '@/lib/push/nativeNotifications'
import type { RutinaRow } from '@/types/rutinas'
import {
  addDaysToDateKey,
  minutesSinceMidnightLocal,
  toDateKeyLocal,
} from '@/utils/agendaTime'

/** Gracia tras la hora de inicio: si abriste la app un poco tarde, igual suena. */
const GRACE_MIN = 45
const INTRADAY_DEFAULT_START = 7 * 60
const INTRADAY_DEFAULT_END = 22 * 60
const MAX_ALARM_SNOOZES = 3

type ActiveAlarm = {
  rutinaId: number
  title: string
  occurrenceDate: string
  slotKey: string
  /** Modo Alarma (web): contador de pospuestos ya usados. */
  isAlarm?: boolean
  snoozeCount?: number
}

type Snooze = ActiveAlarm & { dueAt: number }

function firedKey(slotKey: string): string {
  return `bloomora:rutina-alarm-fired:${slotKey}`
}

function hasFired(slotKey: string): boolean {
  try {
    return localStorage.getItem(firedKey(slotKey)) === '1'
  } catch {
    return false
  }
}

function markFired(slotKey: string): void {
  try {
    localStorage.setItem(firedKey(slotKey), '1')
  } catch {
    /* ignore */
  }
}

function alarmSnoozeStorageKey(rutinaId: number, dayKey: string): string {
  return `bloomora:rutina-alarm-snooze-count:${rutinaId}:${dayKey}`
}

function readAlarmSnoozeCount(rutinaId: number, dayKey: string): number {
  try {
    const n = Number(localStorage.getItem(alarmSnoozeStorageKey(rutinaId, dayKey)))
    return Number.isFinite(n) && n > 0 ? Math.min(n, MAX_ALARM_SNOOZES) : 0
  } catch {
    return 0
  }
}

function writeAlarmSnoozeCount(rutinaId: number, dayKey: string, count: number): void {
  try {
    localStorage.setItem(alarmSnoozeStorageKey(rutinaId, dayKey), String(count))
  } catch {
    /* ignore */
  }
}

function clearAlarmSnoozeCount(rutinaId: number, dayKey: string): void {
  try {
    localStorage.removeItem(alarmSnoozeStorageKey(rutinaId, dayKey))
  } catch {
    /* ignore */
  }
}

function labelOf(r: RutinaRow): string {
  return r.emoji ? `${r.emoji} ${r.title}` : r.title
}

/** ¿Debe sonar ahora esta rutina? (misma lógica aproximada que los pushes). */
function dueSlotsForRutina(
  r: RutinaRow,
  todayKey: string,
  nowMin: number,
  isDoneToday: boolean,
): ActiveAlarm[] {
  if (!r.is_active || r.is_flexible) return []
  if (!occursOn(r, todayKey)) return []
  if (isDoneToday) return []

  const out: ActiveAlarm[] = []
  const title = labelOf(r)

  // C21 · En APK el modo Alarma lo hace sonar solo el nativo (AlarmManager).
  if (r.alarm_min != null) {
    if (isBloomoraNativeApp()) return out
    const minute = r.alarm_min
    if (nowMin >= minute && nowMin < minute + GRACE_MIN) {
      const slotKey = `${r.id}:alarm:${todayKey}`
      if (!hasFired(slotKey)) {
        out.push({
          rutinaId: r.id,
          title,
          occurrenceDate: todayKey,
          slotKey,
          isAlarm: true,
          snoozeCount: readAlarmSnoozeCount(r.id, todayKey),
        })
      }
    }
    return out
  }

  if (r.frequency === 'intraday') {
    if (!r.remind_same_day || !r.interval_min) return out
    const start = r.start_min ?? INTRADAY_DEFAULT_START
    const end = r.end_min ?? INTRADAY_DEFAULT_END
    for (let t = start; t <= end; t += r.interval_min) {
      if (nowMin < t || nowMin > t + GRACE_MIN) continue
      const slotKey = `${r.id}:intra:${todayKey}:${t}`
      if (hasFired(slotKey)) continue
      out.push({
        rutinaId: r.id,
        title,
        occurrenceDate: todayKey,
        slotKey,
      })
    }
    return out
  }

  if (r.remind_same_day) {
    const minute =
      r.start_min != null ? r.start_min : (r.same_day_min ?? SAME_DAY_NO_TIME_MIN)
    const end = r.end_min != null ? r.end_min : minute + GRACE_MIN
    // A la hora de inicio, o si el bloque sigue en curso y aún no sonó.
    if (nowMin >= minute && nowMin < end) {
      const slotKey = `${r.id}:same:${todayKey}`
      if (!hasFired(slotKey)) {
        out.push({
          rutinaId: r.id,
          title,
          occurrenceDate: todayKey,
          slotKey,
        })
      }
    }
  }

  return out
}

/** Programa avisos nativos/web de rutinas y muestra el modal Bloomy in-app. */
export function RutinasPushHost() {
  const { cedula } = useUserPhone()
  const todayKey = toDateKeyLocal(new Date())
  const toKey = addDaysToDateKey(todayKey, 8)
  const fromKey = addDaysToDateKey(todayKey, -2)
  const rutinasQuery = useRutinas(cedula)
  const occQuery = useRutinaOccurrences(cedula, fromKey, toKey)
  const { setStatus } = useRutinaMutations(cedula)
  const lastSigRef = useRef<string | null>(null)
  const ringingRef = useRef(false)
  const knownAlarmIdsRef = useRef<Set<number>>(new Set())

  const [active, setActive] = useState<ActiveAlarm | null>(null)
  const [snoozes, setSnoozes] = useState<Snooze[]>([])
  const [clockNow, setClockNow] = useState(() => new Date())

  const occMap = useMemo(
    () => indexOccurrences(occQuery.data ?? []),
    [occQuery.data],
  )
  const rutinas = rutinasQuery.data ?? []

  const dismissAlarm = useCallback(() => {
    ringingRef.current = false
    stopGoalAlarmLoop()
    setActive(null)
  }, [])

  const trigger = useCallback((alarm: ActiveAlarm) => {
    if (ringingRef.current) return
    ringingRef.current = true
    markFired(alarm.slotKey)
    setSnoozes((prev) => prev.filter((s) => s.slotKey !== alarm.slotKey))
    setActive(alarm)
    setClockNow(new Date())
    startGoalAlarmLoop('amanecer')
  }, [])

  const scan = useCallback(() => {
    if (active || ringingRef.current) return
    const now = new Date()
    const nowMs = now.getTime()
    const dayKey = toDateKeyLocal(now)
    const nowMin = minutesSinceMidnightLocal(now)

    for (const snooze of snoozes) {
      if (nowMs >= snooze.dueAt) {
        trigger(snooze)
        return
      }
    }

    for (const r of rutinas) {
      const done =
        occMap.get(`${r.id}|${dayKey}`)?.status === 'done' ||
        occMap.get(`${r.id}|${dayKey}`)?.status === 'skipped'
      const due = dueSlotsForRutina(r, dayKey, nowMin, done)
      if (due[0]) {
        trigger(due[0])
        return
      }
    }
  }, [active, occMap, rutinas, snoozes, trigger])

  useEffect(() => {
    if (!cedula) return
    scan()
    const id = window.setInterval(scan, 3_000)
    const onVis = () => {
      if (document.visibilityState === 'visible') scan()
    }
    document.addEventListener('visibilitychange', onVis)
    window.addEventListener('focus', onVis)
    return () => {
      window.clearInterval(id)
      document.removeEventListener('visibilitychange', onVis)
      window.removeEventListener('focus', onVis)
    }
  }, [cedula, scan])

  useEffect(() => {
    if (!cedula) return
    if (!rutinasQuery.isSuccess || !occQuery.isSuccess) return
    if (rutinas.length === 0) return
    const items = buildRutinaPushItems(rutinas, occMap, new Date(), 7)
    const sig = JSON.stringify(
      items.map((i) => [i.sendAt, i.tag, i.body, i.kind]).sort(),
    )
    if (sig === lastSigRef.current) return
    lastSigRef.current = sig

    const dayKey = toDateKeyLocal(new Date())
    const activeAlarmIds = new Set(
      rutinas
        .filter((r) => r.alarm_min != null && r.is_active)
        .map((r) => r.id),
    )
    const snoozeCancel: number[] = []
    for (const id of knownAlarmIdsRef.current) {
      if (!activeAlarmIds.has(id)) snoozeCancel.push(id)
    }
    for (const r of rutinas) {
      if (r.alarm_min == null) continue
      const st = occMap.get(`${r.id}|${dayKey}`)?.status
      if (!r.is_active || st === 'done' || st === 'skipped') {
        snoozeCancel.push(r.id)
      }
    }
    knownAlarmIdsRef.current = activeAlarmIds

    void (async () => {
      if (snoozeCancel.length) await cancelRutinaAlarmSnoozes(snoozeCancel)
      await enableBloomoraPush()
      if (isBloomoraNativeApp()) await ensureNativeNotificationsReady()
      await schedulePushGroup('rutinas', items)
    })()
  }, [
    cedula,
    rutinasQuery.isSuccess,
    rutinas,
    occQuery.isSuccess,
    occMap,
  ])

  useEffect(() => {
    const onVis = () => {
      if (document.visibilityState === 'visible') lastSigRef.current = null
    }
    document.addEventListener('visibilitychange', onVis)
    return () => document.removeEventListener('visibilitychange', onVis)
  }, [])

  useEffect(() => {
    if (!isBloomoraNativeApp()) return
    return addNativeNotificationListeners({
      onReceived: (extra) => {
        if (extra?.kind !== 'rutinas') return
        const id =
          typeof extra.rutinaId === 'string'
            ? Number(extra.rutinaId)
            : Number(extra.rutinaId)
        const r = rutinas.find((x) => x.id === id)
        if (!r || r.alarm_min != null) return
        const dayKey = toDateKeyLocal(new Date())
        trigger({
          rutinaId: r.id,
          title: labelOf(r),
          occurrenceDate: dayKey,
          slotKey: `${r.id}:native:${dayKey}:${Date.now()}`,
        })
      },
      onAction: (extra) => {
        if (extra?.kind !== 'rutinas') return
        const id = Number(extra.rutinaId)
        const r = rutinas.find((x) => x.id === id)
        if (!r || r.alarm_min != null) return
        const dayKey = toDateKeyLocal(new Date())
        trigger({
          rutinaId: r.id,
          title: labelOf(r),
          occurrenceDate: dayKey,
          slotKey: `${r.id}:native:${dayKey}:${Date.now()}`,
        })
      },
    })
  }, [rutinas, trigger])

  useEffect(() => {
    if (!active) return
    const id = window.setInterval(() => setClockNow(new Date()), 1000)
    return () => window.clearInterval(id)
  }, [active])

  useEffect(() => () => stopGoalAlarmLoop(), [])

  if (!active) return null

  const isAlarm = !!active.isAlarm
  const snoozeCount = active.snoozeCount ?? 0
  const remaining = MAX_ALARM_SNOOZES - snoozeCount

  const actions = [
    {
      label: 'Completar',
      variant: 'primary' as const,
      onClick: () => {
        const snap = active
        if (snap.isAlarm) clearAlarmSnoozeCount(snap.rutinaId, snap.occurrenceDate)
        dismissAlarm()
        void cancelRutinaAlarmSnoozes([snap.rutinaId])
        setStatus.mutate({
          activityId: snap.rutinaId,
          occurrenceDate: snap.occurrenceDate,
          status: 'done',
        })
      },
    },
    ...(isAlarm
      ? remaining > 0
        ? [
            {
              label: `Posponer 5 min (quedan ${remaining})`,
              onClick: () => {
                const snap = active
                const nextCount = (snap.snoozeCount ?? 0) + 1
                writeAlarmSnoozeCount(snap.rutinaId, snap.occurrenceDate, nextCount)
                dismissAlarm()
                setSnoozes((prev) => [
                  ...prev.filter((s) => s.slotKey !== snap.slotKey),
                  {
                    ...snap,
                    snoozeCount: nextCount,
                    dueAt: Date.now() + 5 * 60 * 1000,
                  },
                ])
              },
            },
          ]
        : []
      : [
          {
            label: 'Posponer 5 min',
            onClick: () => {
              const snap = active
              dismissAlarm()
              setSnoozes((prev) => [
                ...prev.filter((s) => s.slotKey !== snap.slotKey),
                { ...snap, dueAt: Date.now() + 5 * 60 * 1000 },
              ])
            },
          },
        ]),
    {
      label: 'Detener',
      onClick: () => {
        const snap = active
        if (snap.isAlarm) clearAlarmSnoozeCount(snap.rutinaId, snap.occurrenceDate)
        void cancelRutinaAlarmSnoozes([snap.rutinaId])
        dismissAlarm()
      },
      variant: 'muted' as const,
    },
  ]

  return (
    <BloomyAlarmModal
      title="¡Recuerda!"
      subtitle={isAlarm ? 'Alarma de rutina' : 'Toca tu rutina'}
      detail={active.title}
      clockNow={clockNow}
      actions={actions}
    />
  )
}
