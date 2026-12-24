import { useUserPhone } from '@/contexts/UserPhoneContext'
import { useBloomoraProfile } from '@/hooks/useBloomoraProfile'
import {
  formatProfileGreeting,
  profileFirstName,
} from '@/lib/profileAvatarSrc'
import { mockProfileFirstName } from '@/data/dashboardMock'
import { cn } from '@/utils/cn'

/** Saludo "Feliz Navidad" el 24 de diciembre y el 25 hasta las 12:00 m. (hora local). */
export function isChristmasGreetingWindow(now = new Date()): boolean {
  const month = now.getMonth() + 1
  const day = now.getDate()
  const hour = now.getHours()
  return (month === 12 && day === 24) || (month === 12 && day === 25 && hour < 12)
}

type DashboardGreetingProps = {
  firstName?: string
  title?: string
  subtitle?: string
  className?: string
}

/**
 * Saludo o título de página fuera del navbar (mismo ancho que el grid).
 */
export function DashboardGreeting({
  firstName: firstNameProp,
  title,
  subtitle,
  className,
}: DashboardGreetingProps) {
  const { phone } = useUserPhone()
  const { data: profile } = useBloomoraProfile(phone)

  const displayName =
    firstNameProp != null && String(firstNameProp).trim() !== ''
      ? formatProfileGreeting(String(firstNameProp), mockProfileFirstName)
      : profileFirstName(profile ?? undefined, mockProfileFirstName)

  const christmasGreeting = title == null && isChristmasGreetingWindow()
  const name = displayName.trim()
  const heading =
    title ??
    (christmasGreeting
      ? name
        ? `Feliz Navidad, ${name}`
        : 'Feliz Navidad'
      : `Hola, ${displayName}`)
  const sub = subtitle?.trim() ?? ''

  return (
    <header
      className={cn(
        'flex flex-col items-start gap-1 pb-4 pt-6 max-[599px]:pb-4 max-[599px]:pt-6 min-[600px]:pb-6 min-[600px]:pt-8 min-[1024px]:pb-6 min-[1024px]:pt-10',
        className,
      )}
    >
      <h1 className="text-[1.625rem] font-bold tracking-tight text-bloomora-deep max-[599px]:text-[1.625rem] min-[600px]:text-[1.75rem] min-[1024px]:text-[2rem]">
        {christmasGreeting ? (
          <span className="inline-flex items-center gap-[0.35em]">
            <span className="relative inline-block pb-[0.12em]">
              {heading}
              <span
                aria-hidden
                className="pointer-events-none absolute inset-x-0 bottom-0 h-[2px] rounded-full opacity-70"
                style={{
                  background:
                    'linear-gradient(90deg, var(--color-bloomora-rose-deep), var(--color-bloomora-blush))',
                }}
              />
            </span>
            <svg
              aria-hidden
              viewBox="0 0 24 24"
              fill="currentColor"
              className="h-[0.62em] w-[0.62em] shrink-0 text-bloomora-rose"
            >
              <path d="M12 2.5c.6 4.6 2.9 6.9 7.5 7.5-4.6.6-6.9 2.9-7.5 7.5-.6-4.6-2.9-6.9-7.5-7.5 4.6-.6 6.9-2.9 7.5-7.5Z" />
            </svg>
          </span>
        ) : (
          heading
        )}
      </h1>
      {sub ? (
        <p className="text-[0.9375rem] font-medium text-bloomora-violet min-[1024px]:text-[1.0625rem]">
          {sub}
        </p>
      ) : null}
    </header>
  )
}
