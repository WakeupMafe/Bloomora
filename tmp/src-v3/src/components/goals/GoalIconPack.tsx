import type { MockGoalRow } from '@/data/dashboardMock'

export type GoalIconId =
  | 'lectura'
  | 'escribir'
  | 'ejercicio'
  | 'agua'
  | 'enfoque'
  | 'estudio'
  | 'sueno'
  | 'ahorro'
  | 'salud'
  | 'creativo'
  | 'habito'
  | 'logro'

export const GOAL_ICON_PACK: readonly { id: GoalIconId; label: string }[] = [
  { id: 'lectura', label: 'Lectura' },
  { id: 'escribir', label: 'Escribir' },
  { id: 'ejercicio', label: 'Ejercicio' },
  { id: 'agua', label: 'Agua' },
  { id: 'enfoque', label: 'Enfoque' },
  { id: 'estudio', label: 'Estudio' },
  { id: 'sueno', label: 'Sueño' },
  { id: 'ahorro', label: 'Ahorro' },
  { id: 'salud', label: 'Salud' },
  { id: 'creativo', label: 'Creativo' },
  { id: 'habito', label: 'Hábito' },
  { id: 'logro', label: 'Logro' },
] as const

export function stripLeadingEmoji(text: string): string {
  return text.replace(/^[\p{Extended_Pictographic}\uFE0F\u200D\s]+/u, '').trim() || text
}

export function inferGoalIconId(
  title: string,
  accent?: MockGoalRow['accent'],
): GoalIconId {
  const t = title.toLowerCase()
  if (/leer|libro|lectura|página|pagina/.test(t)) return 'lectura'
  if (/escrib|dios|diario|orar|oración|oracion|gratitud|nota/.test(t)) return 'escribir'
  if (/ejerc|gym|correr|caminar|entren|cardio|fuerza|yoga|pilates/.test(t)) return 'ejercicio'
  if (/agua|hidrat|vasos|litro/.test(t)) return 'agua'
  if (/estudi|ingl[eé]s|curso|clase|aprender|c[oó]digo|program/.test(t)) return 'estudio'
  if (/dorm|sueñ|suen|descans|acostar|madrugar/.test(t)) return 'sueno'
  if (/ahorr|dinero|finanz|gast|presupuest/.test(t)) return 'ahorro'
  if (/salud|medit|comer|fruta|vitamina|piel|skincare/.test(t)) return 'salud'
  if (/creativ|diseñ|disen|dibuj|pint|m[uú]sic|proyect/.test(t)) return 'creativo'
  if (/enfoqu|focus|productiv|sin celular|pantalla|pomodoro/.test(t)) return 'enfoque'
  const accentKey = accent as string | undefined
  if (accentKey === 'sky') return 'agua'
  if (accentKey === 'rose') return 'salud'
  if (accentKey === 'lilac') return 'enfoque'
  return 'habito'
}

export function GoalIcon({
  id,
  className = 'size-5',
}: {
  id: GoalIconId
  className?: string
}) {
  const common = {
    viewBox: '0 0 24 24',
    fill: 'none',
    stroke: 'currentColor',
    strokeWidth: 1.85,
    strokeLinecap: 'round' as const,
    strokeLinejoin: 'round' as const,
    className,
    'aria-hidden': true as const,
  }

  switch (id) {
    case 'lectura':
      return (
        <svg {...common}>
          <path d="M2 5.5A2.5 2.5 0 0 1 4.5 3H10a2 2 0 0 1 2 2v15a2 2 0 0 0-2-2H4.5A2.5 2.5 0 0 0 2 20.5z" />
          <path d="M22 5.5A2.5 2.5 0 0 0 19.5 3H14a2 2 0 0 0-2 2v15a2 2 0 0 1 2-2h5.5a2.5 2.5 0 0 1 2.5 2.5z" />
        </svg>
      )
    case 'escribir':
      return (
        <svg {...common}>
          <path d="M12 20h9" />
          <path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4Z" />
        </svg>
      )
    case 'ejercicio':
      return (
        <svg {...common}>
          <path d="M6.5 6.5v11" />
          <path d="M17.5 6.5v11" />
          <path d="M3 9.5v5" />
          <path d="M21 9.5v5" />
          <path d="M6.5 12h11" />
        </svg>
      )
    case 'agua':
      return (
        <svg {...common}>
          <path d="M12 2.7C12 2.7 6 9.3 6 14a6 6 0 0 0 12 0c0-4.7-6-11.3-6-11.3z" />
        </svg>
      )
    case 'enfoque':
      return (
        <svg {...common}>
          <circle cx="12" cy="12" r="9" />
          <circle cx="12" cy="12" r="5" />
          <circle cx="12" cy="12" r="1.5" />
        </svg>
      )
    case 'estudio':
      return (
        <svg {...common}>
          <path d="M22 10 12 5 2 10l10 5 10-5Z" />
          <path d="M6 12v5c0 1.7 2.7 3 6 3s6-1.3 6-3v-5" />
        </svg>
      )
    case 'sueno':
      return (
        <svg {...common}>
          <path d="M21 12.8A9 9 0 1 1 11.2 3a7 7 0 0 0 9.8 9.8Z" />
        </svg>
      )
    case 'ahorro':
      return (
        <svg {...common}>
          <rect x="3" y="6" width="18" height="12" rx="3" />
          <circle cx="12" cy="12" r="2.5" />
        </svg>
      )
    case 'salud':
      return (
        <svg {...common}>
          <path d="M12 21s-7-4.5-9-9a5.5 5.5 0 0 1 9-6 5.5 5.5 0 0 1 9 6c-2 4.5-9 9-9 9Z" />
        </svg>
      )
    case 'creativo':
      return (
        <svg {...common}>
          <path d="M12 3v3" />
          <path d="M12 18v3" />
          <path d="M3 12h3" />
          <path d="M18 12h3" />
          <circle cx="12" cy="12" r="4" />
        </svg>
      )
    case 'logro':
      return (
        <svg {...common}>
          <circle cx="12" cy="8" r="5" />
          <path d="M8.5 12.5 7 21l5-2.5L17 21l-1.5-8.5" />
        </svg>
      )
    case 'habito':
    default:
      return (
        <svg {...common}>
          <circle cx="12" cy="12" r="9" />
          <path d="M12 7v5l3 2" />
        </svg>
      )
  }
}

export function GoalMilestoneIcon({ className = 'size-3.5 shrink-0' }: { className?: string }) {
  return <GoalIcon id="logro" className={className} />
}
