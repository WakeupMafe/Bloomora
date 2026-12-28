import { useEffect, useMemo, useRef, useState } from 'react'
import { Link, NavLink, useLocation } from 'react-router-dom'
import { BloomoraLogo } from '@/components/brand/BloomoraLogo'
import { BloomoraImage } from '@/components/ui/BloomoraImage'
import { BloomoraConfirmDialog } from '@/components/ui/BloomoraConfirmDialog'
import { useBloomoraToast } from '@/contexts/BloomoraToastContext'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import { usePurgePreviousAgendaMonth } from '@/hooks/useAgendaDayOperations'
import { useBloomoraProfile } from '@/hooks/useBloomoraProfile'
import { useIsAdmin } from '@/hooks/useAdmin'
import {
  formatYearMonthLabel,
  previousYearMonthLocal,
} from '@/utils/agendaTime'
import {
  formatProfileGreeting,
  profileAvatarSrc,
  profileFirstName,
} from '@/lib/profileAvatarSrc'
import { mockProfileFirstName } from '@/data/dashboardMock'
import { openInstallFlow } from '@/features/pwa/InstallBloomoraPrompt'
import { usePopoverDismiss } from '@/hooks/usePopoverDismiss'
import { RutinasBellButton } from '@/features/rutinas/RutinasBellButton'
import { usePwaInstall } from '@/hooks/usePwaInstall'
import { isBloomoraNativeApp } from '@/lib/nativePlatform'
import {
  getNativePermissionStatus,
  nativePermissionsIncomplete,
  openNativeNotificationsPanel,
} from '@/lib/push/nativeNotifications'
import { cn } from '@/utils/cn'
import {
  isTaskCompleteSoundEnabled,
  playTaskCompleteSound,
  setTaskCompleteSoundEnabled,
} from '@/utils/taskCompleteSound'

const NAV_ITEMS = [
  { to: '/app', label: 'Hoy', match: 'hoy' as const },
  { to: '/app/goals/overview', label: 'Metas', match: 'metas' as const },
  { to: '/app/lists', label: 'Listas', match: 'listas' as const },
  {
    to: '/app/study-tools',
    label: 'Herramientas',
    match: 'herramientas' as const,
  },
] as const

type NavMatch = (typeof NAV_ITEMS)[number]['match']

function resolveActiveTab(pathname: string): NavMatch | null {
  if (
    pathname.startsWith('/app/study-tools') ||
    pathname.startsWith('/app/pomodoro') ||
    pathname.startsWith('/app/flashcards') ||
    pathname.startsWith('/app/english-notes')
  ) {
    return 'herramientas'
  }
  if (pathname.startsWith('/app/lists') || pathname.startsWith('/app/shopping')) {
    return 'listas'
  }
  if (pathname.startsWith('/app/goals')) {
    return 'metas'
  }
  if (
    pathname === '/app' ||
    pathname === '/app/' ||
    pathname.startsWith('/app/today') ||
    pathname.startsWith('/app/agenda') ||
    pathname.startsWith('/app/tasks') ||
    pathname.startsWith('/app/routines')
  ) {
    return 'hoy'
  }
  return null
}

const TAB_ICON_CLASS = 'size-[26px] shrink-0'

function TabIconHoy({ className }: { className?: string }) {
  return (
    <svg
      className={cn(TAB_ICON_CLASS, className)}
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth="1.75"
      strokeLinecap="round"
      strokeLinejoin="round"
      aria-hidden
    >
      <path d="M3 10.6 12 3.4l9 7.2" />
      <path d="M5.4 9v10.4a1.4 1.4 0 0 0 1.4 1.4h10.4a1.4 1.4 0 0 0 1.4-1.4V9" />
      <path d="M9.8 20.8v-5.4a2.2 2.2 0 0 1 4.4 0v5.4" />
    </svg>
  )
}

function TabIconMetas({ className }: { className?: string }) {
  return (
    <svg
      className={cn(TAB_ICON_CLASS, className)}
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth="1.75"
      strokeLinecap="round"
      strokeLinejoin="round"
      aria-hidden
    >
      <circle cx="12" cy="12" r="8.6" />
      <circle cx="12" cy="12" r="4.8" />
      <circle cx="12" cy="12" r="1.2" />
    </svg>
  )
}

function TabIconListas({ className }: { className?: string }) {
  return (
    <svg
      className={cn(TAB_ICON_CLASS, className)}
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth="1.75"
      strokeLinecap="round"
      strokeLinejoin="round"
      aria-hidden
    >
      <path d="m3.4 6.2 1.5 1.5 2.7-3" />
      <path d="m3.4 12.2 1.5 1.5 2.7-3" />
      <path d="m3.4 18.2 1.5 1.5 2.7-3" />
      <path d="M11 6.4h9.6" />
      <path d="M11 12.4h9.6" />
      <path d="M11 18.4h9.6" />
    </svg>
  )
}

function TabIconHerramientas({ className }: { className?: string }) {
  return (
    <svg
      className={cn(TAB_ICON_CLASS, className)}
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth="1.75"
      strokeLinecap="round"
      strokeLinejoin="round"
      aria-hidden
    >
      <rect x="3.4" y="3.4" width="7" height="7" rx="2.1" />
      <rect x="13.6" y="3.4" width="7" height="7" rx="2.1" />
      <rect x="3.4" y="13.6" width="7" height="7" rx="2.1" />
      <rect x="13.6" y="13.6" width="7" height="7" rx="2.1" />
    </svg>
  )
}

const TAB_ICONS = {
  hoy: TabIconHoy,
  metas: TabIconMetas,
  listas: TabIconListas,
  herramientas: TabIconHerramientas,
} as const

/**
 * Chrome compartido de `/app`: navbar 64px + tab bar móvil (≤599px).
 */
export function DashboardShellNav() {
  const location = useLocation()
  const active = resolveActiveTab(location.pathname)
  const { phone, cedula, logoutPhone } = useUserPhone()
  const { data: profile } = useBloomoraProfile(phone)
  const { data: isAdmin } = useIsAdmin()
  const { showToast } = useBloomoraToast()
  const purgeMonth = usePurgePreviousAgendaMonth(cedula)
  const [purgeConfirmOpen, setPurgeConfirmOpen] = useState(false)
  const purgeTargetYm = useMemo(() => previousYearMonthLocal(), [])
  const purgeTargetLabel = useMemo(
    () => formatYearMonthLabel(purgeTargetYm),
    [purgeTargetYm],
  )

  const displayName = profileFirstName(
    profile ?? undefined,
    mockProfileFirstName,
  )
  const greetingName = formatProfileGreeting(
    profile?.full_name,
    mockProfileFirstName,
  )
  const avatarUrl = profileAvatarSrc(profile ?? undefined)

  const { isStandalone } = usePwaInstall()
  const nativeApp = isBloomoraNativeApp()
  const [menuOpen, setMenuOpen] = useState(false)
  const [notificationsPending, setNotificationsPending] = useState(false)
  const [taskCompleteSoundOn, setTaskCompleteSoundOn] = useState(() =>
    isTaskCompleteSoundEnabled(),
  )
  const triggerRef = useRef<HTMLButtonElement>(null)
  const menuRef = useRef<HTMLDivElement>(null)
  usePopoverDismiss(menuOpen, triggerRef, menuRef, () => setMenuOpen(false))

  useEffect(() => {
    if (!nativeApp) return
    const syncPending = () => {
      void getNativePermissionStatus().then((status) => {
        setNotificationsPending(nativePermissionsIncomplete(status))
      })
    }
    syncPending()
    const onVis = () => {
      if (document.visibilityState === 'visible') syncPending()
    }
    document.addEventListener('visibilitychange', onVis)
    window.addEventListener('focus', onVis)
    return () => {
      document.removeEventListener('visibilitychange', onVis)
      window.removeEventListener('focus', onVis)
    }
  }, [nativeApp, menuOpen])

  return (
    <>
      <BloomoraConfirmDialog
        open={purgeConfirmOpen}
        title={`¿Eliminar tareas de ${purgeTargetLabel}?`}
        description={`Se borrarán todas las tareas de agenda de ${purgeTargetLabel}. Tus metas y el seguimiento del tracker no se modifican.`}
        cancelLabel="Cancelar"
        confirmLabel="Sí, eliminar"
        tone="danger"
        isPending={purgeMonth.isPending}
        onCancel={() => setPurgeConfirmOpen(false)}
        onConfirm={() => {
          purgeMonth.mutate(purgeTargetYm, {
            onSuccess: (result) => {
              showToast(
                result.deletedPlans > 0
                  ? `Tareas de ${purgeTargetLabel} eliminadas.`
                  : `No había tareas guardadas en ${purgeTargetLabel}.`,
              )
              setPurgeConfirmOpen(false)
            },
            onError: (err) => {
              showToast(
                err instanceof Error
                  ? err.message
                  : 'No se pudo limpiar el mes anterior.',
              )
            },
          })
        }}
      />

      <header className="sticky top-0 z-40 border-b border-bloomora-line bg-bloomora-white/90 backdrop-blur-md">
        <div className="app-shell-nav-inner mx-auto flex h-16 max-w-[1184px] items-center gap-4 min-[600px]:gap-6 min-[1024px]:gap-8">
          <Link
            to="/app"
            className="shrink-0 rounded-lg focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-bloomora-lilac"
            aria-label="Bloomora — inicio"
          >
            <BloomoraLogo size="sm" priority />
          </Link>

          <nav
            className="ml-1 hidden min-w-0 flex-1 items-center gap-1 min-[600px]:flex"
            aria-label="Secciones principales"
          >
            {NAV_ITEMS.map((item) => {
              const isOn = active === item.match
              return (
                <NavLink
                  key={item.to}
                  to={item.to}
                  end={item.match === 'hoy'}
                  className={cn(
                    'inline-flex h-10 min-h-10 items-center rounded-pill px-4 text-[0.9375rem] font-semibold transition',
                    isOn
                      ? 'bg-bloomora-blush text-bloomora-deep'
                      : 'text-bloomora-violet hover:bg-bloomora-mist/80 hover:text-bloomora-deep',
                  )}
                  aria-current={isOn ? 'page' : undefined}
                >
                  {item.label}
                </NavLink>
              )
            })}
          </nav>

          <div className="relative ml-auto flex shrink-0 items-center gap-2">
            <RutinasBellButton />
            <div className="relative shrink-0">
            <button
              ref={triggerRef}
              type="button"
              aria-expanded={menuOpen}
              aria-haspopup="menu"
              aria-label={`Menú de cuenta de ${greetingName}`}
              id="app-shell-profile-trigger"
              onClick={() => setMenuOpen((o) => !o)}
              className="grid size-11 place-items-center overflow-hidden rounded-full bg-bloomora-mist ring-2 ring-bloomora-white outline outline-2 outline-bloomora-line transition hover:outline-bloomora-lilac/50 focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-bloomora-lilac"
            >
              <BloomoraImage
                src={avatarUrl}
                alt=""
                aria-hidden
                size="thumb"
                className="h-full w-full object-cover object-center"
              />
            </button>

            {menuOpen ? (
              <div
                ref={menuRef}
                id="app-shell-profile-menu"
                role="menu"
                aria-labelledby="app-shell-profile-trigger"
                className="absolute right-0 z-50 mt-2 min-w-[16rem] overflow-hidden rounded-[10px] border border-bloomora-line/30 bg-bloomora-white py-1 shadow-[0_14px_40px_rgba(91,74,140,0.16)]"
              >
                <p className="truncate px-3 py-2 text-xs font-semibold text-bloomora-text-muted">
                  {displayName}
                </p>
                <Link
                  to="/app/profile"
                  role="menuitem"
                  className="block px-3 py-2.5 text-sm font-medium text-bloomora-deep transition hover:bg-bloomora-mist/90"
                  onClick={() => setMenuOpen(false)}
                >
                  Editar perfil
                </Link>
                {nativeApp ? (
                  <button
                    type="button"
                    role="menuitem"
                    className="flex w-full items-center gap-2 px-3 py-2.5 text-left text-sm font-medium text-bloomora-deep transition hover:bg-bloomora-mist/90"
                    onClick={() => {
                      setMenuOpen(false)
                      openNativeNotificationsPanel()
                    }}
                  >
                    <svg
                      viewBox="0 0 24 24"
                      className="size-4 shrink-0"
                      fill="none"
                      stroke="currentColor"
                      strokeWidth="1.75"
                      strokeLinecap="round"
                      strokeLinejoin="round"
                      aria-hidden
                    >
                      <path d="M6 8a6 6 0 0 1 12 0c0 7 3 9 3 9H3s3-2 3-9" />
                      <path d="M10 21a2 2 0 0 0 4 0" />
                    </svg>
                    <span className="min-w-0 flex-1">Notificaciones</span>
                    {notificationsPending ? (
                      <span className="shrink-0 rounded-full bg-[color:var(--bloomora-surface-3)] px-1.5 py-0.5 text-[0.625rem] font-bold text-[color:var(--bloomora-accent)] ring-1 ring-[color:var(--bloomora-border)]">
                        Pendiente
                      </span>
                    ) : null}
                  </button>
                ) : null}
                <button
                  type="button"
                  role="menuitemcheckbox"
                  aria-checked={taskCompleteSoundOn}
                  className="flex w-full items-center gap-2 px-3 py-2.5 text-left text-sm font-medium text-bloomora-deep transition hover:bg-bloomora-mist/90"
                  onClick={() => {
                    const next = !taskCompleteSoundOn
                    setTaskCompleteSoundEnabled(next)
                    setTaskCompleteSoundOn(next)
                    if (next) playTaskCompleteSound()
                  }}
                >
                  <svg
                    viewBox="0 0 24 24"
                    className="size-4 shrink-0"
                    fill="none"
                    stroke="currentColor"
                    strokeWidth="1.75"
                    strokeLinecap="round"
                    strokeLinejoin="round"
                    aria-hidden
                  >
                    <path d="M11 5 6 9H3v6h3l5 4V5z" />
                    {taskCompleteSoundOn ? (
                      <>
                        <path d="M15.5 8.5a5 5 0 0 1 0 7" />
                        <path d="M18.2 6a8.5 8.5 0 0 1 0 12" />
                      </>
                    ) : (
                      <>
                        <path d="m16 9 5 6" />
                        <path d="m21 9-5 6" />
                      </>
                    )}
                  </svg>
                  <span className="min-w-0 flex-1">Sonido al completar</span>
                  <span
                    className={cn(
                      'shrink-0 rounded-full px-1.5 py-0.5 text-[0.625rem] font-bold ring-1',
                      taskCompleteSoundOn
                        ? 'bg-[color:var(--bloomora-surface-3)] text-[color:var(--bloomora-accent)] ring-[color:var(--bloomora-border)]'
                        : 'bg-bloomora-mist text-bloomora-text-muted ring-[color:var(--bloomora-border)]',
                    )}
                  >
                    {taskCompleteSoundOn ? 'Activo' : 'Desactivado'}
                  </span>
                </button>
                {isAdmin === true ? (
                  <Link
                    to="/app/admin"
                    role="menuitem"
                    className="block px-3 py-2.5 text-sm font-medium text-bloomora-deep transition hover:bg-bloomora-mist/90"
                    onClick={() => setMenuOpen(false)}
                  >
                    Panel admin
                  </Link>
                ) : null}
                {!isStandalone ? (
                  <button
                    type="button"
                    role="menuitem"
                    className="block w-full px-3 py-2.5 text-left text-sm font-medium text-bloomora-deep transition hover:bg-bloomora-mist/90"
                    onClick={() => {
                      setMenuOpen(false)
                      openInstallFlow()
                    }}
                  >
                    Instalar Bloomora
                  </button>
                ) : null}
                <button
                  type="button"
                  role="menuitem"
                  className="block w-full px-3 py-2.5 text-left text-sm font-medium text-bloomora-deep transition hover:bg-bloomora-mist/90"
                  onClick={() => {
                    setMenuOpen(false)
                    setPurgeConfirmOpen(true)
                  }}
                >
                  Limpiar tareas de {purgeTargetLabel}
                </button>
                <button
                  type="button"
                  role="menuitem"
                  className="block w-full px-3 py-2.5 text-left text-sm font-medium text-bloomora-deep transition hover:bg-bloomora-mist/90"
                  onClick={() => {
                    setMenuOpen(false)
                    logoutPhone()
                    window.location.assign('/entrar')
                  }}
                >
                  Cerrar sesión
                </button>
                <Link
                  to="/"
                  role="menuitem"
                  className="block px-3 py-2.5 text-sm font-medium text-bloomora-deep transition hover:bg-bloomora-mist/90"
                  onClick={() => setMenuOpen(false)}
                >
                  Inicio
                </Link>
              </div>
            ) : null}
            </div>
          </div>
        </div>
      </header>

      <nav
        className="app-shell-mobile-tabs fixed inset-x-0 bottom-0 z-40 border-t border-bloomora-line bg-bloomora-white min-[600px]:hidden"
        aria-label="Navegación principal"
      >
        <div className="mx-auto flex h-[72px] max-w-[1184px] items-stretch justify-around px-1 pb-[env(safe-area-inset-bottom,0px)]">
          {NAV_ITEMS.map((item) => {
            const isOn = active === item.match
            const Icon = TAB_ICONS[item.match]
            return (
              <NavLink
                key={item.to}
                to={item.to}
                end={item.match === 'hoy'}
                title={item.label}
                aria-label={item.label}
                className={cn(
                  'group flex min-h-12 min-w-[4rem] flex-1 flex-col items-center justify-center px-0.5 outline-none',
                  isOn
                    ? 'text-[color:var(--color-bloomora-violet)]'
                    : 'text-[color:var(--color-bloomora-text-muted)]',
                )}
                aria-current={isOn ? 'page' : undefined}
              >
                <span
                  className={cn(
                    'flex aspect-[1.6] max-w-full flex-col items-center justify-center gap-1 rounded-pill origin-center transition-[transform,background-color,color,box-shadow] duration-200 ease-out',
                    'group-hover:scale-[1.06] group-active:scale-[0.94]',
                    'motion-reduce:transition-none motion-reduce:group-hover:scale-100 motion-reduce:group-active:scale-100',
                    'group-focus-visible:outline group-focus-visible:outline-2 group-focus-visible:outline-offset-2 group-focus-visible:outline-bloomora-lilac',
                    isOn
                      ? 'h-11 bg-[color:var(--color-bloomora-lavender-100)] px-4 text-[color:var(--color-bloomora-violet)] shadow-[inset_0_0_0_1px_var(--color-bloomora-line)]'
                      : 'h-11 bg-transparent px-4 group-hover:bg-[color:var(--color-bloomora-lavender-50)] group-hover:text-[color:var(--color-bloomora-violet)] group-active:bg-[color:var(--color-bloomora-lavender-100)] group-active:text-[color:var(--color-bloomora-violet)]',
                  )}
                >
                  <Icon />
                  {isOn ? (
                    <span
                      className="size-1 rounded-full bg-[color:var(--color-bloomora-violet)]"
                      aria-hidden
                    />
                  ) : null}
                </span>
              </NavLink>
            )
          })}
        </div>
      </nav>
    </>
  )
}
