import { useMemo } from 'react'
import { Link } from 'react-router-dom'
import { DashboardCard } from '@/components/dashboard/DashboardCard'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import { RutinaDayItemRow } from '@/features/rutinas/RutinaDayItemRow'
import {
  firstOfMonth,
  formatTimeRange,
  indexOccurrences,
  itemsForDay,
  mondayOf,
} from '@/features/rutinas/rutinaRecurrence'
import { useAutoRutinasToHoy, useRutinaOccurrences, useRutinas } from '@/hooks/useRutinas'
import { addDaysToDateKey, toDateKeyLocal } from '@/utils/agendaTime'
import { cn } from '@/utils/cn'

const linkClass =
  'inline-flex min-h-11 shrink-0 items-center justify-center rounded-pill border-2 border-[color:var(--bloomora-border)] bg-bloomora-white px-[1.125rem] text-[0.9375rem] font-bold text-bloomora-violet transition hover:bg-[color:var(--bloomora-surface-3)]/70'

export function RutinasTodayCard({ className }: { className?: string }) {
  const { cedula } = useUserPhone()
  const todayKey = toDateKeyLocal(new Date())
  const tomorrowKey = addDaysToDateKey(todayKey, 1)
  const monday = mondayOf(todayKey)
  const monthStart = firstOfMonth(todayKey)
  const fromKey = monthStart < monday ? monthStart : monday

  const { data: rutinas, isLoading } = useRutinas(cedula)
  const { data: occurrences } = useRutinaOccurrences(cedula, fromKey, tomorrowKey)
  useAutoRutinasToHoy(cedula, rutinas, occurrences, todayKey)

  const occMap = useMemo(() => indexOccurrences(occurrences ?? []), [occurrences])
  const list = rutinas ?? []
  const todayItems = itemsForDay(list, occMap, todayKey)
  const flexPending = itemsForDay(list, occMap, todayKey, { includeFlexible: true }).filter(
    (i) => i.flexible && i.occurrence?.status !== 'done',
  )
  const tomorrowItems = itemsForDay(list, occMap, tomorrowKey)

  if (isLoading || !cedula) return null

  if (list.length === 0) {
    return (
      <DashboardCard className={cn('px-5 py-4', className)}>
        <div className="flex flex-wrap items-center justify-between gap-3">
          <p className="min-w-0 flex-[1_1_14rem] text-[0.9375rem] font-semibold text-bloomora-violet">
            🗓️ Crea rutinas para tus clases y actividades que se repiten.
          </p>
          <Link to="/app/routines?nueva=1" className={linkClass}>
            Crear rutina
          </Link>
        </div>
      </DashboardCard>
    )
  }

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

  return (
    <DashboardCard className={cn('gap-4 p-[clamp(1.25rem,3vw,1.75rem)]', className)}>
      <header className="flex flex-wrap items-start justify-between gap-3">
        <div className="min-w-0">
          <h2 className="text-[clamp(1.125rem,2.5vw,1.375rem)] font-bold tracking-tight text-bloomora-deep">
            Rutinas · hoy y mañana
          </h2>
          <p className="mt-0.5 text-[0.9375rem] text-bloomora-violet">
            {todayItems.length === 0
              ? 'Hoy no tienes rutinas con día fijo'
              : `Hoy tienes ${todayItems.length} rutina${todayItems.length === 1 ? '' : 's'}`}
          </p>
        </div>
        <Link to="/app/routines" className={linkClass}>
          Ver todas
        </Link>
      </header>

      <div className="grid grid-cols-[repeat(auto-fit,minmax(min(100%,20rem),1fr))] gap-4">
        {todayItems.length > 0 ? (
          <ul className="grid content-start gap-2">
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

        <div className="grid content-start gap-3">
          <p className="rounded-2xl bg-bloomora-blush/70 px-4 py-3 text-sm font-semibold text-bloomora-deep">
            {tomorrowText}
          </p>
          {flexPending.length > 0 ? (
            <div className="grid gap-2">
              <p className="text-xs font-bold uppercase tracking-wide text-bloomora-text-muted">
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
        </div>
      </div>
    </DashboardCard>
  )
}
