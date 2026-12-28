import { useCallback, useEffect, useId, useState, type ReactNode } from 'react'
import { createPortal } from 'react-dom'
import { useQueryClient } from '@tanstack/react-query'
import { Button } from '@/components/ui/Button'
import type { MockGoalRow } from '@/data/dashboardMock'
import { goalsQueryKey } from '@/features/goals/goalDayMarkState'
import { GoalLineIcon, type GoalLineIconName } from '@/features/goals/GoalLineIcon'
import { formatMeasureNumber } from '@/features/goals/goalMeasure'
import {
  getHealthStatus,
  getTodaySteps,
  linkHealthSteps,
  onAppForeground,
  openHealthConnectSettings,
  readHealthStepsLink,
  requestStepsPermission,
  syncHealthStepsToGoal,
  unlinkHealthSteps,
  type HealthStatus,
} from '@/lib/health/nativeHealthSteps'
import { cn } from '@/utils/cn'

type Message = { kind: 'info' | 'error'; text: string }

const PERMISSION_DENIED_TEXT =
  'Permiso no concedido. Si Android ya no muestra el aviso, actívalo desde Abrir Health Connect.'

function formatSyncTime(at: number): string {
  return new Date(at).toLocaleString('es-CO', {
    day: 'numeric',
    month: 'short',
    hour: 'numeric',
    minute: '2-digit',
  })
}

function Row({
  icon,
  title,
  detail,
  children,
}: {
  icon: GoalLineIconName
  title: string
  detail: string
  children?: ReactNode
}) {
  return (
    <li className="flex items-center gap-3 rounded-2xl bg-[color:var(--bloomora-surface-2)] px-3 py-2.5 ring-1 ring-[color:var(--bloomora-border)]">
      <GoalLineIcon
        name={icon}
        className="size-5 shrink-0 text-[color:var(--bloomora-accent)]"
      />
      <div className="min-w-0 flex-1">
        <p className="text-sm font-semibold text-[color:var(--bloomora-text)]">{title}</p>
        <p className="text-xs leading-snug text-[color:var(--bloomora-text-muted)]">{detail}</p>
      </div>
      {children}
    </li>
  )
}

export function GoalHealthStepsModal({
  goal,
  cedula,
  onClose,
}: {
  goal: MockGoalRow
  cedula: string | null
  onClose: () => void
}) {
  const titleId = useId()
  const qc = useQueryClient()
  const [status, setStatus] = useState<HealthStatus | null>(null)
  const [steps, setSteps] = useState<number | null>(null)
  const [link, setLink] = useState(readHealthStepsLink)
  const [busy, setBusy] = useState(false)
  const [message, setMessage] = useState<Message | null>(null)

  const refresh = useCallback(async () => {
    const next = await getHealthStatus()
    setStatus(next)
    if (!next.hasStepsPermission) {
      setSteps(null)
      return
    }
    try {
      setSteps((await getTodaySteps()).steps)
    } catch {
      setSteps(null)
    }
  }, [])

  /* Al volver de Play Store o de los ajustes, el estado puede haber cambiado. */
  useEffect(() => {
    void refresh()
    return onAppForeground(() => void refresh())
  }, [refresh])

  useEffect(() => {
    const onKey = (event: KeyboardEvent) => {
      if (event.key === 'Escape') onClose()
    }
    document.addEventListener('keydown', onKey)
    return () => document.removeEventListener('keydown', onKey)
  }, [onClose])

  const availability = status?.availability
  const available = availability === 'available'
  const granted = status?.hasStepsPermission === true
  const linked = link?.goalId === goal.id
  const otherGoalTitle =
    link && !linked
      ? qc
          .getQueryData<MockGoalRow[]>(goalsQueryKey(cedula))
          ?.find((item) => item.id === link.goalId)?.title
      : undefined
  const unit = goal.measure?.unit ?? ''
  const unitIsSteps = /paso/i.test(unit)

  /** Evita toques dobles y convierte cualquier fallo en un aviso. */
  const run = async (action: () => Promise<void>, errorText: string) => {
    if (busy) return
    setBusy(true)
    setMessage(null)
    try {
      await action()
    } catch {
      setMessage({ kind: 'error', text: errorText })
    } finally {
      setBusy(false)
    }
  }

  const askPermission = async (): Promise<boolean> => {
    const result = await requestStepsPermission()
    if (result.openedStore) {
      setMessage({ kind: 'info', text: 'Instala o actualiza Health Connect y vuelve a Bloomora.' })
      return false
    }
    await refresh()
    if (!result.granted) setMessage({ kind: 'error', text: PERMISSION_DENIED_TEXT })
    return result.granted
  }

  const syncNow = async () => {
    if (!cedula) return
    const result = await syncHealthStepsToGoal(qc, cedula, goal.id)
    setLink(readHealthStepsLink())
    if (result.steps != null) setSteps(result.steps)
    setMessage(
      result.outcome === 'skipped'
        ? { kind: 'error', text: 'No se pudo actualizar la meta ahora. Intenta de nuevo.' }
        : {
            kind: 'info',
            text:
              result.outcome === 'saved'
                ? 'Pasos de hoy guardados en tu meta.'
                : result.outcome === 'unchanged'
                  ? 'Tu meta ya estaba al día.'
                  : 'Health Connect aún no tiene pasos de hoy.',
          },
    )
  }

  const toggleLink = () =>
    run(async () => {
      if (linked) {
        unlinkHealthSteps()
        setLink(null)
        return
      }
      if (!granted && !(await askPermission())) return
      linkHealthSteps(goal.id)
      setLink(readHealthStepsLink())
      await syncNow()
    }, 'No se pudo completar. Intenta de nuevo.')

  const availabilityText = !status
    ? 'Consultando…'
    : available
      ? 'Disponible en este celular'
      : availability === 'update_required'
        ? 'Falta instalarlo o actualizarlo'
        : 'No disponible en este celular'

  const linkText = linked
    ? 'Activo: se actualiza al abrir Bloomora'
    : otherGoalTitle
      ? `Al activarlo, dejará de actualizar «${otherGoalTitle}»`
      : 'Inactivo'

  const stepsText =
    linked && link.lastSyncAt != null
      ? `Última sincronización: ${formatSyncTime(link.lastSyncAt)}`
      : granted
        ? 'Leídos de Health Connect'
        : 'Falta el permiso de lectura'

  return createPortal(
    <>
      <button
        type="button"
        aria-label="Cerrar"
        className="fixed inset-0 border-0 bg-[color:var(--bloomora-overlay)] p-0"
        style={{ zIndex: 10080 }}
        onClick={onClose}
      />
      <div
        role="dialog"
        aria-modal="true"
        aria-labelledby={titleId}
        className="fixed left-1/2 top-1/2 flex max-h-[calc(100dvh-2rem)] w-[min(calc(100%-1.5rem),24rem)] -translate-x-1/2 -translate-y-1/2 flex-col gap-3 overflow-y-auto rounded-[1.25rem] border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] p-[clamp(0.9rem,3.5vw,1.25rem)] shadow-[0_16px_40px_rgba(0,0,0,0.18)]"
        style={{ zIndex: 10085 }}
      >
        <div className="flex items-center justify-between gap-3">
          <h2 id={titleId} className="text-base font-bold text-[color:var(--bloomora-text)]">
            Pasos automáticos
          </h2>
          <button
            type="button"
            aria-label="Cerrar"
            onClick={onClose}
            className="inline-flex size-9 shrink-0 items-center justify-center rounded-full text-[color:var(--bloomora-text-muted)] transition hover:bg-[color:var(--bloomora-surface-3)]"
          >
            <svg
              viewBox="0 0 24 24"
              className="size-4"
              fill="none"
              stroke="currentColor"
              strokeWidth="2"
              strokeLinecap="round"
              aria-hidden
            >
              <path d="M6 6l12 12M18 6 6 18" />
            </svg>
          </button>
        </div>

        <ul className="flex flex-col gap-2">
          <Row icon="heart" title="Health Connect" detail={availabilityText}>
            {availability === 'update_required' ? (
              <Button
                size="sm"
                variant="secondary"
                className="shrink-0"
                disabled={busy}
                onClick={() =>
                  void run(async () => {
                    await askPermission()
                  }, 'No se pudo abrir Play Store.')
                }
              >
                Instalar
              </Button>
            ) : null}
          </Row>

          <Row
            icon="check"
            title="Permiso de pasos"
            detail={granted ? 'Concedido, solo lectura' : 'Sin conceder'}
          >
            {available && !granted ? (
              <Button
                size="sm"
                variant="secondary"
                className="shrink-0"
                disabled={busy}
                onClick={() =>
                  void run(async () => {
                    await askPermission()
                  }, 'No se pudo pedir el permiso. Intenta de nuevo.')
                }
              >
                Conceder
              </Button>
            ) : null}
          </Row>

          <Row icon="repeat" title="Vincular con esta meta" detail={linkText}>
            <button
              type="button"
              role="switch"
              aria-checked={linked}
              aria-label="Vincular pasos automáticos con esta meta"
              disabled={busy || (!available && !linked)}
              onClick={() => void toggleLink()}
              className={cn(
                'relative h-7 w-12 shrink-0 rounded-full transition disabled:opacity-45',
                linked
                  ? 'bg-[color:var(--bloomora-accent-bg)]'
                  : 'bg-[color:var(--bloomora-surface-3)] ring-1 ring-[color:var(--bloomora-border)]',
              )}
            >
              <span
                className={cn(
                  'absolute top-1 size-5 rounded-full bg-[color:var(--bloomora-surface-1)] shadow transition-[left]',
                  linked ? 'left-6' : 'left-1',
                )}
              />
            </button>
          </Row>

          <Row icon="steps" title="Pasos de hoy" detail={stepsText}>
            <span className="shrink-0 text-lg font-bold tabular-nums text-[color:var(--bloomora-text)]">
              {steps != null ? formatMeasureNumber(steps) : '—'}
            </span>
          </Row>
        </ul>

        {!unitIsSteps ? (
          <p className="text-xs leading-relaxed text-[color:var(--bloomora-text-muted)]">
            Esta meta se mide en {unit || 'otra unidad'}. Al vincularla se guardará el número de
            pasos.
          </p>
        ) : null}

        {message ? (
          <p
            role="status"
            className={cn(
              'rounded-2xl px-3 py-2 text-xs font-semibold leading-relaxed',
              message.kind === 'error'
                ? 'bg-[color:var(--bloomora-danger-soft)] text-[color:var(--bloomora-danger-fg)]'
                : 'bg-[color:var(--bloomora-surface-3)] text-[color:var(--bloomora-text)]',
            )}
          >
            {message.text}
          </p>
        ) : null}

        <Button
          fullWidth
          className="shrink-0"
          disabled={busy || !linked || !granted}
          onClick={() =>
            void run(syncNow, 'No se pudo sincronizar. Revisa tu conexión e intenta de nuevo.')
          }
        >
          Sincronizar ahora
        </Button>
        {available ? (
          <Button
            variant="ghost"
            size="sm"
            fullWidth
            className="shrink-0"
            disabled={busy}
            onClick={() =>
              void run(openHealthConnectSettings, 'No se pudo abrir Health Connect.')
            }
          >
            Abrir Health Connect
          </Button>
        ) : null}

        <p className="text-xs leading-relaxed text-[color:var(--bloomora-text-muted)]">
          Para que lleguen los pasos de tu Smart Band, activa Mi Fitness → Perfil → Datos de
          terceros → Health Connect.
        </p>
      </div>
    </>,
    document.body,
  )
}
