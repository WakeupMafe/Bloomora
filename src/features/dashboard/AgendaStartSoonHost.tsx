import { useEffect, useMemo, useRef, useState } from 'react'
import type { AgendaTask } from '@/data/dashboardMock'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import { useAgendaStartSoonAlerts } from '@/hooks/useAgendaStartSoonAlerts'
import { useBloomoraAgenda } from '@/hooks/useBloomoraAgenda'
import { useBloomoraProfile } from '@/hooks/useBloomoraProfile'
import {
  cancelPushGroup,
  enableBloomoraPush,
  schedulePushGroup,
  type PushItem,
} from '@/lib/push/bloomoraPush'
import {
  addDaysToDateKey,
  formatMinutes12h,
  toDateKeyLocal,
} from '@/utils/agendaTime'

/** Convierte las tareas de un día en avisos push: inicio −2 min y fin de bloque. */
function buildAgendaPushItems(dayKey: string, tasks: AgendaTask[]): PushItem[] {
  const [y, m, d] = dayKey.split('-').map(Number)
  const midnight = new Date(y, m - 1, d).getTime()
  return tasks
    .filter((t) => !t.completed)
    .flatMap((t) => [
      {
        sendAt: midnight + (t.startMin - 2) * 60_000,
        title: 'Bloomora · Agenda',
        body: `En 2 minutos empieza «${t.title}» · ${formatMinutes12h(t.startMin)}`,
        tag: `bloomora-agenda-start-${dayKey}-${t.id}`,
        url: '/app/agenda',
      },
      {
        sendAt: midnight + t.endMin * 60_000,
        title: 'Bloomora · Agenda',
        body: `Terminó el bloque «${t.title}» · ${formatMinutes12h(t.endMin)}`,
        tag: `bloomora-agenda-end-${dayKey}-${t.id}`,
        url: '/app/agenda',
      },
    ])
}

const AUTO_DISMISS_MS = 11_000

export function AgendaStartSoonHost() {
  const { cedula, phone } = useUserPhone()
  const { data: profile } = useBloomoraProfile(phone)
  const notifyOn = profile == null || profile.notify_agenda_block_end !== false

  const [todayKey, setTodayKey] = useState(() => toDateKeyLocal(new Date()))
  useEffect(() => {
    const sync = () => setTodayKey(toDateKeyLocal(new Date()))
    sync()
    const id = window.setInterval(sync, 20_000)
    const onVis = () => {
      if (document.visibilityState === 'visible') sync()
    }
    document.addEventListener('visibilitychange', onVis)
    return () => {
      window.clearInterval(id)
      document.removeEventListener('visibilitychange', onVis)
    }
  }, [])

  const todayQuery = useBloomoraAgenda(cedula, todayKey)
  const tasks = todayQuery.data ?? []
  const dayKeys = useMemo(
    () => [0, 1, 2, 3, 4, 5, 6].map((n) => addDaysToDateKey(todayKey, n)),
    [todayKey],
  )
  const day1Key = dayKeys[1]!
  const day1Query = useBloomoraAgenda(cedula, day1Key)
  const day2Query = useBloomoraAgenda(cedula, dayKeys[2]!)
  const day3Query = useBloomoraAgenda(cedula, dayKeys[3]!)
  const { prompt, dismiss } = useAgendaStartSoonAlerts(todayKey, tasks, {
    enabled: notifyOn && !!cedula,
  })

  // Avisos de agenda (hoy + varios días): nativos en APK / web push en navegador.
  const lastPushSigRef = useRef<string | null>(null)
  const agendaDaysReady =
    todayQuery.isSuccess &&
    day1Query.isSuccess &&
    day2Query.isSuccess &&
    day3Query.isSuccess

  useEffect(() => {
    if (!cedula) return
    if (!notifyOn) {
      if (lastPushSigRef.current !== 'off') {
        lastPushSigRef.current = 'off'
        void cancelPushGroup('agenda')
      }
      return
    }
    // No reprogramar con datos a medio cargar (evita borrar avisos ya guardados).
    if (!agendaDaysReady) return
    const byDay: Array<{ key: string; tasks: AgendaTask[] }> = [
      { key: todayKey, tasks },
      { key: day1Key, tasks: day1Query.data ?? [] },
      { key: dayKeys[2]!, tasks: day2Query.data ?? [] },
      { key: dayKeys[3]!, tasks: day3Query.data ?? [] },
    ]
    const items = byDay.flatMap((d) => buildAgendaPushItems(d.key, d.tasks))
    const sig = JSON.stringify(
      items.map((i) => [i.sendAt, i.body, i.tag]).sort(),
    )
    if (sig === lastPushSigRef.current) return
    lastPushSigRef.current = sig
    void enableBloomoraPush().then(() => schedulePushGroup('agenda', items))
  }, [
    cedula,
    notifyOn,
    todayKey,
    day1Key,
    dayKeys,
    tasks,
    day1Query.data,
    day2Query.data,
    day3Query.data,
    agendaDaysReady,
  ])

  // Al volver a la app, reintentar la programación (p. ej. si se dio permiso después).
  useEffect(() => {
    const onVis = () => {
      if (document.visibilityState === 'visible') lastPushSigRef.current = null
    }
    document.addEventListener('visibilitychange', onVis)
    return () => document.removeEventListener('visibilitychange', onVis)
  }, [])

  const [progressKey, setProgressKey] = useState(0)
  useEffect(() => {
    if (!prompt) return
    setProgressKey((k) => k + 1)
    const id = window.setTimeout(() => dismiss(), AUTO_DISMISS_MS)
    return () => window.clearTimeout(id)
  }, [prompt, dismiss])

  const label = useMemo(() => {
    if (!prompt) return ''
    return `En 2 minutos empieza «${prompt.title}» · ${formatMinutes12h(prompt.startMin)}`
  }, [prompt])

  if (!prompt) return null

  return (
    <div className="pointer-events-none fixed inset-0 z-[280]">
      {/* Móvil / tablet: fondo suave; clic cierra */}
      <button
        type="button"
        aria-label="Cerrar aviso"
        className="pointer-events-auto absolute inset-0 bg-bloomora-deep/25 max-[1023px]:block min-[1024px]:hidden"
        onClick={dismiss}
      />

      <div
        role="status"
        aria-live="polite"
        className={[
          'pointer-events-auto absolute w-[min(100%-2rem,24rem)] font-sans',
          'max-[1023px]:left-1/2 max-[1023px]:top-1/2 max-[1023px]:-translate-x-1/2 max-[1023px]:-translate-y-1/2',
          'min-[1024px]:left-4 min-[1024px]:top-[calc(4rem+0.75rem)] min-[1024px]:max-w-sm min-[1024px]:translate-x-0 min-[1024px]:translate-y-0',
        ].join(' ')}
      >
        <div className="relative overflow-hidden rounded-[28px] border border-[color:var(--bloomora-border)] bg-bloomora-white px-4 pb-3.5 pt-3.5 shadow-[0_12px_32px_rgba(74,52,88,0.16)]">
          <div className="flex items-start gap-3">
            <p className="min-w-0 flex-1 text-[0.9375rem] font-semibold leading-snug text-bloomora-deep">
              {label}
            </p>
            <button
              type="button"
              aria-label="Cerrar"
              onClick={dismiss}
              className="inline-flex size-8 shrink-0 items-center justify-center rounded-pill border border-[color:var(--bloomora-border)] bg-bloomora-mist text-bloomora-violet transition hover:bg-[color:var(--bloomora-surface-3)] focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-bloomora-lilac"
            >
              <svg
                viewBox="0 0 20 20"
                fill="none"
                aria-hidden
                className="size-3.5"
              >
                <path
                  d="M5 5l10 10M15 5L5 15"
                  stroke="currentColor"
                  strokeWidth="2.2"
                  strokeLinecap="round"
                />
              </svg>
            </button>
          </div>
          <div
            key={progressKey}
            className="mt-3 h-1 overflow-hidden rounded-full bg-[color:var(--bloomora-surface-2)]"
          >
            <div
              className="h-full origin-left rounded-full bg-gradient-to-r from-bloomora-lilac to-bloomora-rose"
              style={{
                animation: `agenda-start-soon-progress ${AUTO_DISMISS_MS}ms linear forwards`,
              }}
            />
          </div>
        </div>
      </div>

      <style>{`
        @keyframes agenda-start-soon-progress {
          from { transform: scaleX(1); }
          to { transform: scaleX(0); }
        }
      `}</style>
    </div>
  )
}
