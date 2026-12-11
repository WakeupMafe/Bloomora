import { Button } from '@/components/ui/Button'
import { useBloomoraToast } from '@/contexts/BloomoraToastContext'
import { describeInterval, formatTimeRange } from '@/features/rutinas/rutinaRecurrence'
import { useRutinaMutations } from '@/hooks/useRutinas'
import { messageFromSupabaseError } from '@/lib/supabaseError'
import type { RutinaDayItem } from '@/types/rutinas'
import { toDateKeyLocal } from '@/utils/agendaTime'
import { cn } from '@/utils/cn'

type RutinaDayItemRowProps = {
  item: RutinaDayItem
  /** Día de la agenda al que se lleva la tarea (YYYY-MM-DD). */
  dayKey: string
  cedula: string | null
}

export function RutinaDayItemRow({ item, dayKey, cedula }: RutinaDayItemRowProps) {
  const { setStatus, sendToHoy } = useRutinaMutations(cedula)
  const { showToast } = useBloomoraToast()
  const { rutina, occurrence } = item
  const done = occurrence?.status === 'done'
  const inAgenda = occurrence?.task_id != null
  const isToday = dayKey === toDateKeyLocal(new Date())
  const time = formatTimeRange(rutina)
  const subtitle = item.flexible
    ? rutina.frequency === 'monthly'
      ? 'Cualquier día de este mes'
      : 'Cualquier día de esta semana'
    : rutina.frequency === 'intraday'
      ? time
        ? `${describeInterval(rutina.interval_min)} · ${time}`
        : describeInterval(rutina.interval_min)
      : (time ?? 'Sin hora fija')
  const onError = (err: unknown) => showToast(messageFromSupabaseError(err))

  return (
    <li
      className={cn(
        'flex flex-wrap items-center gap-x-3 gap-y-2 rounded-2xl border border-bloomora-line px-[clamp(0.75rem,2.5vw,1rem)] py-3 transition-colors',
        done ? 'bg-bloomora-blush/70' : 'bg-bloomora-white',
      )}
    >
      <span
        className="grid size-10 shrink-0 place-items-center rounded-full bg-bloomora-blush text-xl text-bloomora-deep"
        aria-hidden
      >
        {rutina.emoji ? (
          rutina.emoji
        ) : (
          <>
            <span className="[[data-bloomora-theme-id='andrew']_&]:hidden">
              🌸
            </span>
            <svg
              viewBox="0 0 24 24"
              fill="none"
              stroke="currentColor"
              strokeWidth="1.9"
              strokeLinecap="round"
              strokeLinejoin="round"
              className="hidden size-4 [[data-bloomora-theme-id='andrew']_&]:block"
            >
              <rect x="3.5" y="4.5" width="17" height="16" rx="3" />
              <path d="M8 2.75v3.5M16 2.75v3.5M3.5 9.5h17" />
              <path d="M8.5 14h2.5M13.5 14h2M8.5 17.25h4" />
            </svg>
          </>
        )}
      </span>
      <div className="min-w-0 flex-[1_1_9rem]">
        <p
          className={cn(
            'text-[0.9375rem] font-bold text-bloomora-deep [overflow-wrap:anywhere]',
            done && 'line-through opacity-70',
          )}
        >
          {rutina.title}
        </p>
        <p className="text-xs font-medium text-bloomora-text-muted">{subtitle}</p>
      </div>
      <div className="flex shrink-0 flex-wrap gap-2">
        <Button
          size="sm"
          variant={done ? 'secondary' : 'primary'}
          disabled={setStatus.isPending}
          onClick={() =>
            setStatus.mutate(
              {
                activityId: rutina.id,
                occurrenceDate: item.occurrenceDate,
                status: done ? 'pending' : 'done',
              },
              { onError },
            )
          }
        >
          {done ? 'Deshacer' : 'Completar'}
        </Button>
        <Button
          size="sm"
          variant="outline"
          disabled={inAgenda || sendToHoy.isPending}
          onClick={() =>
            sendToHoy.mutate(
              { rutina, occurrenceDate: item.occurrenceDate, dayKey },
              {
                onSuccess: (res) => {
                  const isAndrew =
                    typeof document !== 'undefined' &&
                    document.documentElement.getAttribute('data-bloomora-theme-id') === 'andrew'
                  showToast(
                    res.created
                      ? isToday
                        ? isAndrew
                          ? 'Lista en Hoy'
                          : 'Lista en Hoy 🌸'
                        : isAndrew
                          ? 'Lista en la agenda'
                          : 'Lista en la agenda 🌸'
                      : 'Ya estaba en la agenda',
                  )
                },
                onError,
              },
            )
          }
        >
          {inAgenda ? 'En la agenda ✓' : isToday ? 'Llevar a Hoy' : 'Llevar a la agenda'}
        </Button>
      </div>
    </li>
  )
}
