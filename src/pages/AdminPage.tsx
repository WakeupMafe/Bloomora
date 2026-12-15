import { useState, type FormEvent } from 'react'
import { Navigate } from 'react-router-dom'
import { BackButton } from '@/components/navigation/BackButton'
import { Button } from '@/components/ui/Button'
import { Card } from '@/components/ui/Card'
import { PageSpinner } from '@/components/ui/PageSpinner'
import { useBloomoraToast } from '@/contexts/BloomoraToastContext'
import {
  useAdminSummary,
  useAdminUserPlans,
  useAdminUsers,
  useIsAdmin,
  useSetAdminUserPro,
} from '@/hooks/useAdmin'
import { useBloomoraPro } from '@/hooks/useBloomoraPro'

const PAGE_SIZE = 20

function formatBogota(iso: string | null): string {
  if (!iso) return '—'
  const d = new Date(iso)
  if (Number.isNaN(d.getTime())) return '—'
  return d.toLocaleString('es-CO', {
    timeZone: 'America/Bogota',
    dateStyle: 'medium',
    timeStyle: 'short',
  })
}

function Stat({ label, value }: { label: string; value: number | string }) {
  return (
    <Card className="p-[clamp(0.75rem,2.5vw,1.25rem)]">
      <p className="text-xs font-semibold text-bloomora-text-muted">{label}</p>
      <p className="mt-1 text-[clamp(1.25rem,4vw,1.75rem)] font-bold tabular-nums text-bloomora-deep">
        {value}
      </p>
    </Card>
  )
}

function Count({ label, value }: { label: string; value: number }) {
  return (
    <div className="rounded-lg bg-bloomora-mist/80 px-2 py-1.5 text-center">
      <p className="text-[0.6875rem] font-semibold text-bloomora-text-muted">
        {label}
      </p>
      <p className="text-sm font-bold tabular-nums text-bloomora-deep">{value}</p>
    </div>
  )
}

function errorText(err: unknown): string {
  const msg = err instanceof Error ? err.message : ''
  if (msg.includes('rate_limited')) {
    return 'Muchas consultas seguidas. Espera un minuto e intenta de nuevo.'
  }
  if (msg.includes('forbidden')) return 'No tienes permiso para ver esto.'
  return 'No se pudo cargar la información.'
}

export function AdminPage() {
  const { data: isAdmin, isLoading: checking } = useIsAdmin()
  const { previewFree, setPreviewFree } = useBloomoraPro()
  const { showToast } = useBloomoraToast()
  const [page, setPage] = useState(0)
  const [searchInput, setSearchInput] = useState('')
  const [search, setSearch] = useState('')
  const allowed = isAdmin === true

  const summary = useAdminSummary(allowed)
  const users = useAdminUsers(
    { limit: PAGE_SIZE, offset: page * PAGE_SIZE, search },
    allowed,
  )
  const plans = useAdminUserPlans(allowed)
  const setProMut = useSetAdminUserPro()

  const planByKey = new Map(
    (plans.data ?? []).map((p) => [
      `${p.display_name}|${p.cedula_masked}|${p.phone_masked}`,
      p,
    ]),
  )

  if (checking) return <PageSpinner label="Verificando acceso…" />
  if (!allowed) return <Navigate to="/app" replace />

  const rows = users.data ?? []
  const total = rows[0]?.total_count ?? 0
  const lastPage = Math.max(0, Math.ceil(total / PAGE_SIZE) - 1)

  const onSubmit = (e: FormEvent) => {
    e.preventDefault()
    setPage(0)
    setSearch(searchInput)
  }

  return (
    <main className="app-shell-padding--dashboard mx-auto w-full max-w-[1184px] pb-8">
      <div className="mt-6 flex flex-wrap items-center gap-3">
        <BackButton parentTo="/app" parentLabel="Hoy" className="shrink-0" />
        <h1 className="app-fluid-title font-bold tracking-tight text-bloomora-deep">
          Panel admin
        </h1>
      </div>
      <p className="mt-2 text-sm text-bloomora-text-muted">
        Datos enmascarados: no se muestra el contenido de tareas ni notas.
        Puedes activar o desactivar el nivel Pro (30 días) de cada usuario.
      </p>

      <section aria-label="Vista de prueba" className="mt-6">
        <Card className="p-[clamp(0.875rem,3vw,1.25rem)]">
          <h2 className="text-[clamp(1rem,3.5vw,1.125rem)] font-bold text-bloomora-deep">
            Vista de prueba
          </h2>
          <p className="mt-1 text-sm text-bloomora-text-muted">
            {previewFree
              ? 'Viendo como gratis · Volver a Pro'
              : 'Ver la app como usuario gratis'}
          </p>
          <Button
            type="button"
            size="sm"
            variant={previewFree ? 'outline' : 'secondary'}
            className="mt-3 w-[min(100%,20rem)]"
            onClick={() => setPreviewFree(!previewFree)}
          >
            {previewFree
              ? 'Viendo como gratis · Volver a Pro'
              : 'Ver la app como usuario gratis'}
          </Button>
        </Card>
      </section>

      {summary.isError ? (
        <p className="mt-6 text-sm text-bloomora-text-muted">
          {errorText(summary.error)}
        </p>
      ) : (
        <section
          aria-label="Resumen"
          className="mt-6 grid grid-cols-[repeat(auto-fit,minmax(min(100%,9.5rem),1fr))] gap-[clamp(0.5rem,2vw,1rem)]"
        >
          <Stat label="Usuarios" value={summary.data?.total_users ?? '…'} />
          <Stat label="Nuevos (7 días)" value={summary.data?.new_7d ?? '…'} />
          <Stat label="Activos (7 días)" value={summary.data?.active_7d ?? '…'} />
          <Stat label="Tareas" value={summary.data?.tasks ?? '…'} />
          <Stat label="Metas" value={summary.data?.goals ?? '…'} />
          <Stat label="Listas" value={summary.data?.lists ?? '…'} />
          <Stat label="Apuntes" value={summary.data?.notes ?? '…'} />
          <Stat label="Flashcards" value={summary.data?.flashcards ?? '…'} />
        </section>
      )}

      <form onSubmit={onSubmit} className="mt-8 flex flex-wrap items-center gap-2">
        <input
          type="search"
          value={searchInput}
          onChange={(e) => setSearchInput(e.target.value)}
          maxLength={40}
          placeholder="Buscar por nombre"
          aria-label="Buscar por nombre"
          className="min-h-11 w-[min(100%,20rem)] rounded-xl border border-bloomora-line bg-bloomora-white px-4 text-[0.9375rem] text-bloomora-deep outline-none focus-visible:outline focus-visible:outline-2 focus-visible:outline-bloomora-lilac"
        />
        <Button type="submit" variant="secondary" size="md">
          Buscar
        </Button>
      </form>

      {users.isLoading ? (
        <PageSpinner label="Cargando usuarios…" className="min-h-[20vh]" />
      ) : users.isError ? (
        <p className="mt-6 text-sm text-bloomora-text-muted">
          {errorText(users.error)}
        </p>
      ) : rows.length === 0 ? (
        <p className="mt-6 text-sm text-bloomora-text-muted">
          No hay usuarios para mostrar.
        </p>
      ) : (
        <section
          aria-label="Usuarios"
          className="mt-4 grid grid-cols-[repeat(auto-fit,minmax(min(100%,19rem),1fr))] gap-[clamp(0.5rem,2vw,1rem)]"
        >
          {rows.map((u, i) => {
            const planInfo = planByKey.get(
              `${u.display_name}|${u.cedula_masked}|${u.phone_masked}`,
            )
            const isUserPro = planInfo?.is_pro === true
            const togglingThis =
              setProMut.isPending &&
              setProMut.variables?.userId === planInfo?.user_id
            return (
              <Card key={`${u.cedula_masked}-${u.created_at}-${i}`} className="p-[clamp(0.875rem,3vw,1.25rem)]">
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <h2 className="text-base font-bold text-bloomora-deep">
                    {u.display_name}
                  </h2>
                  <span
                    className={
                      isUserPro
                        ? 'inline-flex items-center rounded-full bg-emerald-100 px-2.5 py-0.5 text-xs font-bold text-emerald-800'
                        : 'inline-flex items-center rounded-full bg-bloomora-mist px-2.5 py-0.5 text-xs font-bold text-bloomora-text-muted'
                    }
                  >
                    {isUserPro ? 'Plan Pro' : 'Plan básico'}
                  </span>
                </div>
                <p className="mt-1 text-sm tabular-nums text-bloomora-text-muted">
                  Cédula {u.cedula_masked} · Cel. {u.phone_masked} ·{' '}
                  <span
                    className={
                      u.has_password
                        ? 'font-semibold text-bloomora-violet'
                        : 'font-semibold text-bloomora-rose-deep'
                    }
                  >
                    {u.has_password ? 'Con clave' : 'Sin clave'}
                  </span>
                </p>
                {isUserPro && planInfo?.pro_until ? (
                  <p className="mt-1 text-xs font-semibold text-emerald-700">
                    Pro activo hasta: {formatBogota(planInfo.pro_until)}
                  </p>
                ) : null}
                <dl className="mt-3 grid gap-1 text-sm text-bloomora-deep">
                  <div className="flex justify-between gap-3">
                    <dt className="text-bloomora-text-muted">Registro</dt>
                    <dd>{formatBogota(u.created_at)}</dd>
                  </div>
                  <div className="flex justify-between gap-3">
                    <dt className="text-bloomora-text-muted">Último ingreso</dt>
                    <dd>{formatBogota(u.last_sign_in_at)}</dd>
                  </div>
                  <div className="flex justify-between gap-3">
                    <dt className="text-bloomora-text-muted">Última actividad</dt>
                    <dd>{formatBogota(u.last_activity_at)}</dd>
                  </div>
                </dl>
                <div className="mt-3 grid grid-cols-[repeat(auto-fit,minmax(4.5rem,1fr))] gap-2">
                  <Count label="Tareas" value={u.tasks_count} />
                  <Count label="Metas" value={u.goals_count} />
                  <Count label="Listas" value={u.lists_count} />
                  <Count label="Apuntes" value={u.notes_count} />
                  <Count label="Flashcards" value={u.flashcards_count} />
                  <Count label="Tabatas" value={u.tabatas_count} />
                </div>
                {planInfo ? (
                  <div className="mt-4 pt-3 border-t border-bloomora-line/60">
                    <Button
                      type="button"
                      size="sm"
                      variant={isUserPro ? 'outline' : 'primary'}
                      className="w-full"
                      disabled={togglingThis}
                      onClick={() => {
                        setProMut.mutate(
                          {
                            userId: planInfo.user_id,
                            enable: !isUserPro,
                            days: 30,
                          },
                          {
                            onSuccess: () =>
                              showToast(
                                !isUserPro
                                  ? `Pro activado 30 días para ${u.display_name}`
                                  : `${u.display_name} volvió a plan básico`,
                              ),
                            onError: (err) => showToast(errorText(err)),
                          },
                        )
                      }}
                    >
                      {togglingThis
                        ? 'Guardando…'
                        : isUserPro
                          ? 'Volver a plan básico'
                          : 'Activar Pro (30 días)'}
                    </Button>
                  </div>
                ) : null}
              </Card>
            )
          })}
        </section>
      )}

      {total > PAGE_SIZE ? (
        <div className="mt-6 flex items-center justify-center gap-3">
          <Button
            variant="outline"
            size="sm"
            disabled={page === 0}
            onClick={() => setPage((p) => Math.max(0, p - 1))}
          >
            Anterior
          </Button>
          <span className="text-sm tabular-nums text-bloomora-text-muted">
            Página {page + 1} de {lastPage + 1}
          </span>
          <Button
            variant="outline"
            size="sm"
            disabled={page >= lastPage}
            onClick={() => setPage((p) => Math.min(lastPage, p + 1))}
          >
            Siguiente
          </Button>
        </div>
      ) : null}
    </main>
  )
}
