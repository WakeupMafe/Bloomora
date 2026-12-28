import { useEffect, useId, useMemo, useState, type CSSProperties } from 'react'
import { createPortal } from 'react-dom'
import { Button } from '@/components/ui/Button'
import type { MockGoalRow } from '@/data/dashboardMock'
import { GoalLineIcon, type GoalLineIconName } from '@/features/goals/GoalLineIcon'
import { weekdayMondayFirst } from '@/features/goals/goalTrackerUtils'
import {
  buildGoalWidgetSnapshot,
  buildGoalWidgetTheme,
  requestPinGoalWidget,
  type GoalWidgetDay,
  type GoalWidgetSize,
  type GoalWidgetSnapshot,
  type GoalWidgetTheme,
  type GoalWidgetThemeMode,
  type GoalWidgetViewMode,
} from '@/lib/widgets/nativeGoalWidget'
import { cn } from '@/utils/cn'

const THEME_OPTIONS: readonly (readonly [GoalWidgetThemeMode, string])[] = [
  ['follow', 'Seguir tema de Bloomora'],
  ['light', 'Claro'],
  ['dark', 'Oscuro'],
]
const VIEW_OPTIONS: readonly (readonly [GoalWidgetViewMode, string])[] = [
  ['streak', 'Racha (color)'],
  ['percent', 'Porcentajes (%)'],
]
const SIZE_OPTIONS: readonly (readonly [GoalWidgetSize, string])[] = [
  ['compact', 'Compacto 2×2'],
  ['medium', 'Mediano 4×2'],
]

const WEEKDAYS = ['L', 'M', 'M', 'J', 'V', 'S', 'D']
const NUMBER_FONT = "'Poppins', system-ui, sans-serif"
const PERCENT_FONT = "'sans-serif-condensed', 'Roboto Condensed', 'Arial Narrow', sans-serif"

function OptionGroup<T extends string>({
  label,
  options,
  value,
  onChange,
}: {
  label: string
  options: readonly (readonly [T, string])[]
  value: T
  onChange: (value: T) => void
}) {
  return (
    <div>
      <p className="mb-1 text-xs font-semibold text-[color:var(--bloomora-text-muted)]">{label}</p>
      <div
        role="group"
        aria-label={label}
        className={cn(
          'grid gap-1 rounded-[1.25rem] bg-[color:var(--bloomora-surface-3)] p-1',
          options.length === 3 ? 'grid-cols-[1.7fr_1fr_1fr]' : 'grid-cols-2',
        )}
      >
        {options.map(([id, text]) => (
          <button
            key={id}
            type="button"
            aria-pressed={value === id}
            onClick={() => onChange(id)}
            className={cn(
              'min-h-10 rounded-2xl px-2 text-xs font-bold leading-tight transition',
              'focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-1 focus-visible:outline-[color:var(--bloomora-focus)]',
              value === id
                ? 'bg-[color:var(--bloomora-accent-bg)] text-[color:var(--bloomora-accent-on)]'
                : 'text-[color:var(--bloomora-text-muted)]',
            )}
          >
            {text}
          </button>
        ))}
      </div>
    </div>
  )
}

function PreviewIcon({
  name,
  x,
  y,
  size,
  color,
}: {
  name: GoalLineIconName
  x: number
  y: number
  size: number
  color: string
}) {
  /* GoalLineIcon mide 21×21. */
  return (
    <g transform={`translate(${x} ${y}) scale(${size / 21})`} style={{ color }}>
      <GoalLineIcon name={name} />
    </g>
  )
}

/**
 * Mismas medidas que BloomoraWidgetRenderer.java (160×160 y 330×160): si cambian allá, deben
 * cambiar aquí para que la vista previa siga siendo fiel.
 */
function GoalWidgetPreview({
  snapshot,
  theme,
  size,
  themeMode,
  viewMode,
}: {
  snapshot: GoalWidgetSnapshot
  theme: GoalWidgetTheme
  size: GoalWidgetSize
  themeMode: GoalWidgetThemeMode
  viewMode: GoalWidgetViewMode
}) {
  const tone = themeMode === 'follow' ? theme.active : theme[themeMode]
  const tracker = snapshot.tracker[themeMode === 'follow' ? theme.mode : themeMode]
  const medium = size === 'medium'
  const percentView = viewMode === 'percent'
  const width = medium ? 330 : 160
  const height = 160
  const pad = medium ? 13 : 11
  const gap = medium ? 3 : 2.5
  const gridTop = medium ? pad + 11 : pad + 18 + 6

  const leading = weekdayMondayFirst(snapshot.year, snapshot.month - 1, 1)
  const rows = Math.ceil((leading + snapshot.daysInMonth) / 7)
  const areaW = medium ? width * 0.54 : width - pad * 2
  const areaH = height - gridTop - pad
  const cell = Math.min((areaW - gap * 6) / 7, (areaH - gap * (rows - 1)) / rows)
  const gridW = cell * 7 + gap * 6
  const gridH = cell * rows + gap * (rows - 1)
  const gridX = medium ? width - pad - gridW : pad + (areaW - gridW) / 2
  const gridY = gridTop + (areaH - gridH) / 2
  const radius = cell * 0.26

  const renderCell = (item: GoalWidgetDay) => {
    const slot = leading + item.day - 1
    const x = gridX + (slot % 7) * (cell + gap)
    const y = gridY + Math.floor(slot / 7) * (cell + gap)
    const today = item.day === snapshot.today
    const future = item.future && !item.done
    const filled = item.done && !percentView
    const line = today ? 1.5 : 0.8
    const inset = filled && today ? 2.4 : 0
    const showPercent = item.done && percentView
    const label = showPercent ? `${item.percent}%` : String(item.day)
    const percentWidthEm = 0.8 + 0.5 * Math.max(3, label.length - 1)
    const fontSize = showPercent
      ? Math.min(cell * 0.42, (cell * 0.76) / percentWidthEm)
      : cell * 0.4
    const textColor = filled
      ? tracker.text
      : future
        ? tone.futureText
        : percentView && !item.done && !today
          ? tone.muted
          : tone.text
    return (
      <g key={item.day}>
        {filled || (!percentView && !future) ? (
          <rect
            x={x + inset}
            y={y + inset}
            width={cell - inset * 2}
            height={cell - inset * 2}
            rx={Math.max(1, radius - inset)}
            fill={filled ? tracker.fill : tone.cell}
          />
        ) : null}
        <rect
          x={x + line / 2}
          y={y + line / 2}
          width={cell - line}
          height={cell - line}
          rx={radius - line / 2}
          fill="none"
          stroke={
            today
              ? tone.accent
              : filled
                ? tracker.border
                : future
                  ? tone.futureBorder
                  : tone.cellBorder
          }
          strokeWidth={line}
          strokeDasharray={future ? '1.8 1.6' : undefined}
        />
        <text
          x={x + cell / 2}
          y={y + cell / 2}
          textAnchor="middle"
          dominantBaseline="central"
          fill={textColor}
          fontSize={fontSize}
          fontFamily={showPercent ? PERCENT_FONT : NUMBER_FONT}
          fontWeight={
            showPercent ? ((item.percent ?? 0) >= 100 ? 700 : 400) : today ? 600 : 500
          }
        >
          {label}
        </text>
      </g>
    )
  }

  const streakText = String(snapshot.streak)
  const columnW = gridX - pad - 14
  const titleStyle: CSSProperties = {
    color: tone.text,
    fontFamily: NUMBER_FONT,
    fontWeight: 600,
    overflow: 'hidden',
  }
  const flameX = width - pad - streakText.length * 7.4 - 13

  return (
    <svg
      viewBox={`0 0 ${width} ${height}`}
      role="img"
      aria-label={`Vista previa del gadget de ${snapshot.title}`}
      className={cn('mx-auto block h-auto', medium ? 'w-full' : 'w-[55%]')}
    >
      <rect
        x={0.5}
        y={0.5}
        width={width - 1}
        height={height - 1}
        rx={22}
        fill={tone.surface}
        stroke={tone.border}
      />
      {medium ? (
        <>
          <PreviewIcon name={snapshot.icon} x={pad} y={pad + 1} size={16} color={tone.accent} />
          <foreignObject x={pad + 21} y={pad} width={columnW - 21} height={36}>
            <div
              style={{
                ...titleStyle,
                fontSize: 12.5,
                lineHeight: '17px',
                display: '-webkit-box',
                WebkitLineClamp: 2,
                WebkitBoxOrient: 'vertical',
              }}
            >
              {snapshot.title}
            </div>
          </foreignObject>
          <text x={pad} y={height - pad - 37} fill={tone.text} fontFamily={NUMBER_FONT}>
            <tspan fontSize={27} fontWeight={700}>
              {streakText}
            </tspan>
            <tspan dx={5} fontSize={10} fontWeight={500} fill={tone.muted}>
              de racha
            </tspan>
          </text>
          <text
            x={pad}
            y={height - pad - 18}
            fill={tone.text}
            fontFamily={NUMBER_FONT}
            fontSize={10}
            fontWeight={600}
          >
            {snapshot.doneCount} de {snapshot.daysInMonth} días
          </text>
          <foreignObject x={pad} y={height - pad - 13} width={columnW} height={14}>
            <div
              style={{
                color: tone.muted,
                fontFamily: NUMBER_FONT,
                fontSize: 9.5,
                fontWeight: 500,
                lineHeight: '14px',
                overflow: 'hidden',
                textOverflow: 'ellipsis',
                whiteSpace: 'nowrap',
              }}
            >
              {snapshot.todaySummary}
            </div>
          </foreignObject>
          {WEEKDAYS.map((label, index) => (
            <text
              key={index}
              x={gridX + index * (cell + gap) + cell / 2}
              y={gridY - 6.5}
              textAnchor="middle"
              dominantBaseline="central"
              fill={tone.muted}
              fontFamily={NUMBER_FONT}
              fontSize={7}
              fontWeight={600}
            >
              {label}
            </text>
          ))}
        </>
      ) : (
        <>
          <PreviewIcon name={snapshot.icon} x={pad} y={pad + 2} size={14} color={tone.accent} />
          <foreignObject x={pad + 18} y={pad} width={flameX - pad - 23} height={18}>
            <div
              style={{
                ...titleStyle,
                fontSize: 11,
                lineHeight: '18px',
                textOverflow: 'ellipsis',
                whiteSpace: 'nowrap',
              }}
            >
              {snapshot.title}
            </div>
          </foreignObject>
          <PreviewIcon name="flame" x={flameX} y={pad + 3.5} size={11} color={tone.accent} />
          <text
            x={width - pad}
            y={pad + 9}
            textAnchor="end"
            dominantBaseline="central"
            fill={tone.text}
            fontFamily={NUMBER_FONT}
            fontSize={11.5}
            fontWeight={700}
          >
            {streakText}
          </text>
        </>
      )}
      {snapshot.days.map(renderCell)}
    </svg>
  )
}

type PinState = 'idle' | 'pending' | 'requested' | 'manual' | 'error'

export function GoalWidgetModal({ goal, onClose }: { goal: MockGoalRow; onClose: () => void }) {
  const titleId = useId()
  const [themeMode, setThemeMode] = useState<GoalWidgetThemeMode>('follow')
  const [viewMode, setViewMode] = useState<GoalWidgetViewMode>('streak')
  const [size, setSize] = useState<GoalWidgetSize>('compact')
  const [pinState, setPinState] = useState<PinState>('idle')
  const [theme] = useState(buildGoalWidgetTheme)
  const snapshot = useMemo(() => buildGoalWidgetSnapshot(goal), [goal])

  useEffect(() => {
    const onKey = (event: KeyboardEvent) => {
      if (event.key === 'Escape') onClose()
    }
    document.addEventListener('keydown', onKey)
    return () => document.removeEventListener('keydown', onKey)
  }, [onClose])

  /** Cambiar una opción invalida el aviso del intento anterior. */
  const choose =
    <T,>(set: (value: T) => void) =>
    (value: T) => {
      set(value)
      setPinState('idle')
    }

  const addToHome = async () => {
    setPinState('pending')
    try {
      const { supported } = await requestPinGoalWidget(goal, { size, themeMode, viewMode })
      setPinState(supported ? 'requested' : 'manual')
    } catch {
      setPinState('error')
    }
  }

  const sizeCells = size === 'medium' ? '4×2' : '2×2'
  const message =
    pinState === 'requested'
      ? 'Confirma en el aviso de tu celular para dejarlo en el inicio.'
      : pinState === 'manual'
        ? `Tu celular pide agregarlo a mano: mantén presionado un espacio vacío del inicio, toca Widgets, busca Bloomora y arrastra «Meta ${sizeCells}». Hazlo en los próximos 30 minutos y saldrá con lo que elegiste aquí.`
        : pinState === 'error'
          ? 'No se pudo agregar el gadget. Intenta de nuevo.'
          : null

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
            Crear gadget en inicio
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

        <div className="rounded-[1.1rem] bg-[color:var(--bloomora-surface-3)] p-3">
          <GoalWidgetPreview
            snapshot={snapshot}
            theme={theme}
            size={size}
            themeMode={themeMode}
            viewMode={viewMode}
          />
        </div>

        <OptionGroup
          label="Motivo"
          options={THEME_OPTIONS}
          value={themeMode}
          onChange={choose(setThemeMode)}
        />
        <OptionGroup
          label="Vista"
          options={VIEW_OPTIONS}
          value={viewMode}
          onChange={choose(setViewMode)}
        />
        <OptionGroup
          label="Tamaño"
          options={SIZE_OPTIONS}
          value={size}
          onChange={choose(setSize)}
        />

        {message ? (
          <p
            role="status"
            className={cn(
              'rounded-2xl px-3 py-2 text-xs font-semibold leading-relaxed',
              pinState === 'error'
                ? 'bg-[color:var(--bloomora-danger-soft)] text-[color:var(--bloomora-danger-fg)]'
                : 'bg-[color:var(--bloomora-surface-3)] text-[color:var(--bloomora-text)]',
            )}
          >
            {message}
          </p>
        ) : null}

        <Button
          type="button"
          fullWidth
          className="shrink-0"
          disabled={pinState === 'pending'}
          onClick={() => void addToHome()}
        >
          Agregar a inicio
        </Button>
      </div>
    </>,
    document.body,
  )
}
