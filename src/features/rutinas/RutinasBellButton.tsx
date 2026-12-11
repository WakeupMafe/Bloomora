import { useEffect, useMemo, useRef, useState } from 'react'
import { Link } from 'react-router-dom'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import { RutinaDayItemRow } from '@/features/rutinas/RutinaDayItemRow'
import {
  firstOfMonth,
  formatTimeRange,
  indexOccurrences,
  itemsForDay,
  mondayOf,
} from '@/features/rutinas/rutinaRecurrence'
import {
  isQuickFlashcardComplete,
  isQuickFlashcardDraft,
} from '@/features/flashcards/flashcardQuickMode'
import { splitLeadingEmoji } from '@/features/goals/goalProgress'
import { getMissedGoalsToday } from '@/features/goals/goalSadReminders'
import { useBloomoraEnglishFlashcards } from '@/hooks/useBloomoraEnglishFlashcards'
import { useBloomoraGoals } from '@/hooks/useBloomoraGoals'
import { usePopoverDismiss } from '@/hooks/usePopoverDismiss'
import { useAutoRutinasToHoy, useRutinaOccurrences, useRutinas } from '@/hooks/useRutinas'
import { addDaysToDateKey, toDateKeyLocal } from '@/utils/agendaTime'
import { cn } from '@/utils/cn'

const SEEN_KEY = 'bloomora:rutinas-bell-seen'

const pillClass =
  'inline-flex min-h-9 shrink-0 items-center justify-center rounded-pill border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-2)] px-3 text-xs font-bold text-[color:var(--bloomora-text)] transition hover:bg-[color:var(--bloomora-surface-3)]'

function readSeen(): boolean {
  try {
    return window.sessionStorage.getItem(SEEN_KEY) === '1'
  } catch {
    return false
  }
}

function persistSeen(): void {
  try {
    window.sessionStorage.setItem(SEEN_KEY, '1')
  } catch {
    /* ignore */
  }
}

function BellIcon({ className }: { className?: string }) {
  return (
    <svg
      className={className}
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth="1.8"
      strokeLinecap="round"
      strokeLinejoin="round"
      aria-hidden="true"
    >
      <path d="M6.5 9.5a5.5 5.5 0 0 1 11 0c0 4.2.9 5.6 1.8 6.6.4.4.1 1.1-.5 1.1H5.2c-.6 0-.9-.7-.5-1.1.9-1 1.8-2.4 1.8-6.6Z" />
      <path d="M10 19.2a2 2 0 0 0 4 0" />
    </svg>
  )
}

export function RutinasBellButton() {
  const { cedula } = useUserPhone()
  const todayKey = toDateKeyLocal(new Date())
  const tomorrowKey = addDaysToDateKey(todayKey, 1)
  const monday = mondayOf(todayKey)
  const monthStart = firstOfMonth(todayKey)
  const fromKey = monthStart < monday ? monthStart : monday

  const { data: rutinas, isLoading } = useRutinas(cedula)
  const { data: occurrences } = useRutinaOccurrences(cedula, fromKey, tomorrowKey)
  const { data: flashcards = [] } = useBloomoraEnglishFlashcards(cedula)
  const { data: goals = [] } = useBloomoraGoals(cedula)
  useAutoRutinasToHoy(cedula, rutinas, occurrences, todayKey)

  const pendingFlashcards = useMemo(
    () =>
      flashcards.filter(
        (c) => isQuickFlashcardDraft(c) && !isQuickFlashcardComplete(c),
      ),
    [flashcards],
  )

  const occMap = useMemo(() => indexOccurrences(occurrences ?? []), [occurrences])
  const list = rutinas ?? []
  const todayItems = itemsForDay(list, occMap, todayKey)
  const flexPending = itemsForDay(list, occMap, todayKey, { includeFlexible: true }).filter(
    (i) => i.flexible && i.occurrence?.status !== 'done',
  )
  const tomorrowItems = itemsForDay(list, occMap, tomorrowKey)

  const pendingToday = todayItems.filter((i) => i.occurrence?.status !== 'done')
  const [now, setNow] = useState(() => new Date())
  const missedGoals = getMissedGoalsToday(goals, now)
  const count =
    pendingToday.length +
    flexPending.length +
    tomorrowItems.length +
    (pendingFlashcards.length > 0 ? 1 : 0) +
    missedGoals.length
  const hasAlert = count > 0

  const [open, setOpen] = useState(false)
  const [seen, setSeen] = useState(readSeen)
  const triggerRef = useRef<HTMLButtonElement>(null)
  const panelRef = useRef<HTMLDivElement>(null)

  usePopoverDismiss(open, triggerRef, panelRef, () => setOpen(false))

  useEffect(() => {
    if (!open || seen) return
    persistSeen()
    setSeen(true)
  }, [open, seen])

  useEffect(() => {
    const tick = () => setNow(new Date())
    const id = window.setInterval(tick, 60_000)
    const onVis = () => {
      if (document.visibilityState === 'visible') tick()
    }
    document.addEventListener('visibilitychange', onVis)
    return () => {
      window.clearInterval(id)
      document.removeEventListener('visibilitychange', onVis)
    }
  }, [])

  const ringing = hasAlert && !seen && !open

  const n = tomorrowItems.length
  const tomorrowText =
    n === 0
      ? 'Mañana no tienes rutinas 🌿'
      : `Mañana tienes ${n} actividad${n === 1 ? '' : 'es'}: ${tomorrowItems
          .map((i) => {
            const t = formatTimeRange(i.rutina)
            return `${i.rutina.emoji ? `${i.rutina.emoji} ` : ''}${i.rutina.title}${t ? ` (${t})` : ''}`
          })
          .join(', ')}`

  const close = () => setOpen(false)

  return (
    <>
      <button
        ref={triggerRef}
        type="button"
        aria-expanded={open}
        aria-haspopup="dialog"
        aria-label={
          hasAlert
            ? `Rutinas de hoy y mañana, ${count} pendiente${count === 1 ? '' : 's'}`
            : 'Rutinas de hoy y mañana'
        }
        onClick={() => setOpen((o) => !o)}
        className="relative inline-flex size-10 shrink-0 items-center justify-center rounded-full border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] text-[color:var(--bloomora-text)] transition hover:bg-[color:var(--bloomora-surface-3)] focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[color:var(--bloomora-accent-bg)]"
      >
        <BellIcon className={cn('size-5', ringing && 'bloomora-bell-ring')} />
        {hasAlert ? (
          <span
            aria-hidden
            className="absolute -right-0.5 -top-0.5 grid h-4 min-w-4 place-items-center rounded-full bg-[color:var(--bloomora-accent-bg)] px-1 text-[0.625rem] font-extrabold leading-none text-[color:var(--bloomora-accent-on)] ring-2 ring-[color:var(--bloomora-surface-1)]"
          >
            {count > 9 ? '9+' : count}
          </span>
        ) : null}
      </button>

      {open ? (
        <div
          ref={panelRef}
          role="dialog"
          aria-label="Rutinas · hoy y mañana"
          className="absolute right-0 top-full z-50 mt-2 grid max-h-[min(75dvh,34rem)] w-[min(24rem,calc(100vw-1.5rem))] gap-3 overflow-y-auto overscroll-contain rounded-[10px] border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] p-4 text-[color:var(--bloomora-text)] shadow-xl"
        >
          {missedGoals.length > 0
            ? missedGoals.map((goal) => (
                <Link
                  key={goal.id}
                  to="/app/goals/overview"
                  onClick={close}
                  className="flex items-center gap-3 rounded-[10px] bg-[color:var(--bloomora-surface-2)] px-3 py-2.5 text-sm font-semibold text-[color:var(--bloomora-text)]"
                >
                  <img
                    src="/bloomy-triste-128.webp"
                    srcSet="/bloomy-triste-128.webp 1x, /bloomy-triste-256.webp 2x"
                    width={44}
                    height={44}
                    alt=""
                    loading="lazy"
                    className="size-11 shrink-0 object-contain"
                  />
                  {`Bloomy está triste 🥺 porque olvidaste seguir con tu meta ${splitLeadingEmoji(goal.title).name}`}
                </Link>
              ))
            : null}
          <header className="flex items-start justify-between gap-3">
            <div className="min-w-0">
              <h2 className="text-base font-bold tracking-tight text-[color:var(--bloomora-text)]">
                Rutinas · hoy y mañana
              </h2>
              {!isLoading && list.length > 0 ? (
                <p className="mt-0.5 text-sm text-[color:var(--bloomora-text-muted)]">
                  {todayItems.length === 0
                    ? 'Hoy no tienes rutinas con día fijo'
                    : `Hoy tienes ${todayItems.length} rutina${todayItems.length === 1 ? '' : 's'}`}
                </p>
              ) : null}
            </div>
            {list.length > 0 ? (
              <Link to="/app/routines" className={pillClass} onClick={close}>
                Ver todas
              </Link>
            ) : null}
          </header>

          {isLoading ? (
            <p className="text-sm text-[color:var(--bloomora-text-muted)]">Cargando…</p>
          ) : list.length === 0 ? (
            <div className="grid gap-3 rounded-[10px] bg-[color:var(--bloomora-surface-2)] p-4">
              <p className="text-sm font-semibold text-[color:var(--bloomora-text)]">
                Aún no tienes rutinas. Crea rutinas para tus clases y actividades que se repiten.
              </p>
              <Link
                to="/app/routines?nueva=1"
                className={cn(pillClass, 'justify-self-start')}
                onClick={close}
              >
                Crear rutina
              </Link>
            </div>
          ) : (
            <>
              {todayItems.length > 0 ? (
                <ul className="grid gap-2">
                  {todayItems.map((item) => (
                    <RutinaDayItemRow
                      key={`${item.rutina.id}-${item.occurrenceDate}`}
                      item={item}
                      dayKey={todayKey}
                      cedula={cedula}
                    />
                  ))}
                </ul>
              ) : null}

              <p className="rounded-[10px] bg-[color:var(--bloomora-surface-2)] px-4 py-3 text-sm font-semibold text-[color:var(--bloomora-text)]">
                {tomorrowText}
              </p>

              {flexPending.length > 0 ? (
                <div className="grid gap-2">
                  <p className="text-xs font-bold uppercase tracking-wide text-[color:var(--bloomora-text-muted)]">
                    Pendientes de la semana / mes
                  </p>
                  <ul className="grid gap-2">
                    {flexPending.map((item) => (
                      <RutinaDayItemRow
                        key={`${item.rutina.id}-${item.occurrenceDate}`}
                        item={item}
                        dayKey={todayKey}
                        cedula={cedula}
                      />
                    ))}
                  </ul>
                </div>
              ) : null}
            </>
          )}

          {pendingFlashcards.length > 0 ? (
            <div className="flex items-center justify-between gap-3 rounded-[10px] border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-2)] px-4 py-3">
              <div className="min-w-0">
                <p className="text-xs font-bold uppercase tracking-wide text-[color:var(--bloomora-text-muted)]">
                  Flashcards · Por completar
                </p>
                <p className="mt-0.5 text-sm font-semibold text-[color:var(--bloomora-text)]">
                  Tienes {pendingFlashcards.length}{' '}
                  {pendingFlashcards.length === 1 ? 'tarjeta pendiente' : 'tarjetas pendientes'} por completar
                </p>
              </div>
              <Link to="/app/flashcards" className={pillClass} onClick={close}>
                Completar
              </Link>
            </div>
          ) : null}
        </div>
      ) : null}
    </>
  )
}
