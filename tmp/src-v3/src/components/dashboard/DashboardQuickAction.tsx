import { Link } from 'react-router-dom'
import type { ReactNode } from 'react'
import { cn } from '@/utils/cn'

export type DashboardQuickActionProps = {
  label: string
  description?: string
  icon: ReactNode
  iconClassName?: string
  className?: string
  to?: string
  onClick?: () => void
  disabled?: boolean
  locked?: boolean
}

/** Acceso rápido horizontal para paneles del dashboard, con estilo y foco unificados. */
export function DashboardQuickAction({
  label,
  description,
  icon,
  iconClassName,
  className,
  to,
  onClick,
  disabled = false,
  locked = false,
}: DashboardQuickActionProps) {
  const content = (
    <>
      <span className={cn('flex size-10 shrink-0 items-center justify-center rounded-xl bg-[color:var(--bloomora-surface-2)] text-bloomora-violet ring-1 ring-[color:var(--bloomora-border)] sm:size-11', iconClassName, locked && 'grayscale opacity-75')} aria-hidden>
        {icon}
      </span>
      <span className="min-w-0 flex-1">
        <span className="block truncate text-sm font-bold leading-tight text-bloomora-deep">{label}</span>
        {description ? <span className="mt-0.5 block truncate text-xs leading-snug text-bloomora-text-muted">{description}</span> : null}
      </span>
      {locked ? (
        <span className="inline-flex shrink-0 items-center gap-1 rounded-full bg-bloomora-mist px-2.5 py-1 text-[11px] font-bold text-bloomora-text-muted ring-1 ring-bloomora-line">
          <svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.4" strokeLinecap="round" strokeLinejoin="round" aria-hidden>
            <rect x="3" y="11" width="18" height="11" rx="2" />
            <path d="M7 11V7a5 5 0 0110 0v4" />
          </svg>
          Pro
        </span>
      ) : (
        <span aria-hidden className="text-lg leading-none text-bloomora-text-muted/70">›</span>
      )}
    </>
  )
  const classNames = cn(
    'group flex min-h-[4.25rem] w-full items-center gap-3.5 rounded-[1.125rem] border border-[color:var(--bloomora-border)] bg-bloomora-white px-4 py-3 text-left transition-colors',
    'hover:border-bloomora-lilac/50 hover:bg-[color:var(--bloomora-surface-3)]/35 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-bloomora-lilac/50',
    locked && 'opacity-80',
    disabled && 'pointer-events-none opacity-50',
    className,
  )

  if (to && !disabled) return <Link to={to} className={classNames}>{content}</Link>
  return <button type="button" className={classNames} onClick={onClick} disabled={disabled}>{content}</button>
}
