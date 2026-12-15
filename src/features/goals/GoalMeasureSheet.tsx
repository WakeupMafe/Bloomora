import { useEffect, useId, useRef, useState } from 'react'
import { createPortal } from 'react-dom'
import { Button } from '@/components/ui/Button'
import type { MockGoalRow } from '@/data/dashboardMock'
import { GoalLineIcon } from '@/features/goals/GoalLineIcon'
import {
  activeMacroKeys,
  CHECK_MEASURE,
  formatMeasureNumber,
  MACRO_LABELS,
  measureLabel,
  measureQuestion,
  type GoalMarkValue,
  type MacroKey,
  type MacroValues,
} from '@/features/goals/goalMeasure'
import { splitLeadingEmoji } from '@/features/goals/goalProgress'
import { cn } from '@/utils/cn'

/** Por encima de alertas (10_075) y de la alarma de metas. */
const Z_BACKDROP = 10_080
const Z_SHEET = 10_085

function parseNum(raw: string): number | null {
  const t = raw.trim().replace(',', '.')
  if (!t) return null
  const n = Number(t)
  return Number.isFinite(n) && n >= 0 ? n : null
}

function numText(n: number | null | undefined): string {
  return n == null ? '' : String(n)
}

const inputClass =
  'min-h-11 w-full min-w-0 flex-1 rounded-full border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] px-[0.8125rem] text-center text-base font-bold tabular-nums text-[color:var(--bloomora-text)] outline-none focus:ring-2 focus:ring-[color:var(--bloomora-accent)]'

const stepClass =
  'grid size-11 shrink-0 place-items-center rounded-full bg-[color:var(--bloomora-surface-3)] text-xl font-bold text-[color:var(--bloomora-text)] ring-1 ring-[color:var(--bloomora-border)] transition active:scale-95'

export type GoalMeasureSheetProps = {
  goal: MockGoalRow | null
  initial: GoalMarkValue | null
  dateLabel: string
  onSave: (value: GoalMarkValue) => void
  onCancel: () => void
}

export function GoalMeasureSheet({
  goal,
  initial,
  dateLabel,
  onSave,
  onCancel,
}: GoalMeasureSheetProps) {
  const titleId = useId()
  const firstInputRef = useRef<HTMLInputElement>(null)
  const measure = goal?.measure ?? CHECK_MEASURE
  const [amount, setAmount] = useState('')
  const [macros, setMacros] = useState<Record<MacroKey, string>>({
    protein: '',
    carbs: '',
    fat: '',
  })

  useEffect(() => {
    if (!goal) return
    setAmount(numText(initial?.amount))
    setMacros({
      protein: numText(initial?.macroAmounts?.protein),
      carbs: numText(initial?.macroAmounts?.carbs),
      fat: numText(initial?.macroAmounts?.fat),
    })
    const t = window.setTimeout(() => firstInputRef.current?.focus(), 60)
    return () => window.clearTimeout(t)
  }, [goal, initial])

  useEffect(() => {
    if (!goal) return
    const onKey = (e: KeyboardEvent) => {
      if (e.key === 'Escape') onCancel()
    }
    window.addEventListener('keydown', onKey)
    return () => window.removeEventListener('keydown', onKey)
  }, [goal, onCancel])

  if (!goal) return null

  const { name: goalName } = splitLeadingEmoji(goal.title)
  const unit = measure.unit ?? ''
  const target = measure.dailyTarget ?? 0
  const amountNum = parseNum(amount) ?? 0
  const macroKeys = activeMacroKeys(measure.macroTargets)
  const macroNums: MacroValues = {}
  for (const key of macroKeys) {
    const n = parseNum(macros[key])
    if (n != null) macroNums[key] = n
  }
  const canSave =
    measure.kind === 'amount'
      ? amountNum > 0
      : macroKeys.some((key) => (macroNums[key] ?? 0) > 0)

  const isMax = measure.direction === 'max'
  const over = isMax && target > 0 && amountNum > target
  const fraction = target > 0 ? Math.min(1, Math.max(0, amountNum / target)) : 0
  const step = target >= 1000 ? 100 : 1
  const ringR = 46
  const ringC = 2 * Math.PI * ringR
  const amountLabel = formatMeasureNumber(amountNum)
  const targetLabel = formatMeasureNumber(target)
  const ringDigits = Math.max(
    String(Math.floor(Math.abs(amountNum))).length,
    String(Math.floor(Math.abs(target))).length,
  )
  const ringValueClass =
    ringDigits >= 7
      ? 'text-[clamp(0.72rem,2.6vw,0.88rem)]'
      : ringDigits >= 5
        ? 'text-[clamp(0.88rem,3.2vw,1.05rem)]'
        : 'text-[clamp(1.05rem,3.8vw,1.25rem)]'

  const amountHint =
    target <= 0
      ? ''
      : isMax
        ? over
          ? `Pasaste el máximo por ${formatMeasureNumber(amountNum - target)} ${unit}`
          : `Te quedan ${formatMeasureNumber(target - amountNum)} ${unit}`
        : amountNum >= target
          ? '¡Meta del día cumplida!'
          : `Faltan ${formatMeasureNumber(target - amountNum)} ${unit}`

  const bump = (delta: number) => {
    const next = Math.max(0, Math.round((amountNum + delta) * 100) / 100)
    setAmount(String(next))
  }

  const save = () => {
    if (!canSave) return
    if (measure.kind === 'amount') {
      onSave({ amount: amountNum, macroAmounts: null })
    } else {
      onSave({ amount: null, macroAmounts: macroNums })
    }
  }

  const question = measureQuestion(goal.categoria, measure).replace('hoy', dateLabel)

  return createPortal(
    <>
      <button
        type="button"
        aria-label="Cerrar"
        className="fixed inset-0 border-0 bg-[color:var(--bloomora-overlay)] p-0"
        style={{ zIndex: Z_BACKDROP }}
        onClick={onCancel}
      />
      <div
        role="dialog"
        aria-modal="true"
        aria-labelledby={titleId}
        className="fixed bottom-0 left-1/2 flex max-h-[min(90dvh,40rem)] w-[min(100%,34rem)] -translate-x-1/2 flex-col gap-[1.3125rem] overflow-y-auto rounded-t-[2.125rem] border-t border-[color:var(--bloomora-border)] bg-bloomora-white px-[clamp(1.3125rem,5vw,2.125rem)] pb-[max(2.125rem,env(safe-area-inset-bottom))] pt-[0.8125rem] shadow-[0_-12px_34px_rgba(0,0,0,0.18)]"
        style={{ zIndex: Z_SHEET }}
      >
        <span
          aria-hidden
          className="mx-auto h-[0.3125rem] w-[3.4375rem] rounded-full bg-[color:var(--bloomora-border-strong)] opacity-60"
        />
        <div className="flex flex-col items-center gap-2 text-center">
          <h2 id={titleId} className="text-[1.3125rem] font-bold text-[color:var(--bloomora-text)]">
            {question}
          </h2>
          <span className="inline-flex max-w-full items-center gap-2 rounded-full bg-[color:var(--bloomora-surface-3)] px-[0.8125rem] py-1 text-sm font-bold text-[color:var(--bloomora-accent)] ring-1 ring-[color:var(--bloomora-border)]">
            <span className="truncate">
              {goalName || goal.title} · {measureLabel(goal.categoria, measure)}
            </span>
          </span>
        </div>

        {measure.kind === 'amount' ? (
          <div className="flex flex-col items-center gap-[1.3125rem]">
            <div className="relative mx-auto size-[clamp(8rem,30vw,9.5rem)] shrink-0 overflow-hidden">
              <svg viewBox="0 0 110 110" className="absolute inset-0 size-full -rotate-90" aria-hidden>
                <circle cx="55" cy="55" r={ringR} fill="none" strokeWidth="8" className="stroke-[color:var(--bloomora-surface-3)]" />
                <circle
                  cx="55"
                  cy="55"
                  r={ringR}
                  fill="none"
                  strokeWidth="8"
                  strokeLinecap="round"
                  strokeDasharray={ringC}
                  strokeDashoffset={ringC * (1 - fraction)}
                  className={cn(
                    'transition-[stroke-dashoffset] duration-300',
                    over ? 'stroke-[color:var(--bloomora-danger)]' : 'stroke-[color:var(--bloomora-accent)]',
                  )}
                />
              </svg>
              <div className="absolute inset-0 grid place-items-center px-[1.1rem]">
                <div className="flex max-w-full flex-col items-center justify-center text-center leading-[1.15]">
                  <span
                    className={cn(
                      'max-w-full whitespace-nowrap font-bold tabular-nums text-[color:var(--bloomora-text)]',
                      ringValueClass,
                    )}
                  >
                    {amountLabel}
                  </span>
                  <span className="max-w-full whitespace-nowrap text-[clamp(0.62rem,2.4vw,0.75rem)] font-semibold tabular-nums text-[color:var(--bloomora-text-muted)]">
                    de {targetLabel}
                  </span>
                  <span className="max-w-full whitespace-nowrap text-[clamp(0.58rem,2.2vw,0.7rem)] font-semibold text-[color:var(--bloomora-text-muted)]">
                    {unit}
                  </span>
                </div>
              </div>
            </div>
            <div className="flex w-full items-center gap-2">
              <button type="button" className={stepClass} onClick={() => bump(-step)} aria-label={`Restar ${step}`}>
                −
              </button>
              <input
                ref={firstInputRef}
                type="text"
                inputMode="decimal"
                value={amount}
                onChange={(e) => setAmount(e.target.value)}
                onKeyDown={(e) => {
                  if (e.key === 'Enter') save()
                }}
                aria-label={`Cantidad en ${unit}`}
                placeholder="0"
                className={inputClass}
              />
              <button type="button" className={stepClass} onClick={() => bump(step)} aria-label={`Sumar ${step}`}>
                +
              </button>
              <span className="shrink-0 text-sm font-semibold text-[color:var(--bloomora-text-muted)]">{unit}</span>
            </div>
            {amountHint ? (
              <p
                className={cn(
                  'text-sm font-bold',
                  over ? 'text-[color:var(--bloomora-danger)]' : 'text-[color:var(--bloomora-text-muted)]',
                )}
              >
                {amountHint}
              </p>
            ) : null}
          </div>
        ) : (
          <div className="flex flex-col gap-[0.8125rem]">
            {macroKeys.map((key, i) => {
              const goalG = measure.macroTargets?.[key] ?? 0
              const got = macroNums[key] ?? 0
              const pct = goalG > 0 ? Math.min(100, (got / goalG) * 100) : 0
              return (
                <div
                  key={key}
                  className="grid grid-cols-[1fr_minmax(4.5rem,6.5rem)] items-center gap-x-[0.8125rem] gap-y-2 rounded-[1.3125rem] bg-[color:var(--bloomora-surface-1)] p-[0.8125rem] ring-1 ring-[color:var(--bloomora-border)]"
                >
                  <div className="min-w-0">
                    <p className="text-sm font-bold text-[color:var(--bloomora-text)]">{MACRO_LABELS[key]}</p>
                    <p className="text-xs font-semibold tabular-nums text-[color:var(--bloomora-text-muted)]">
                      {formatMeasureNumber(got)} / {formatMeasureNumber(goalG)} g
                    </p>
                  </div>
                  <input
                    ref={i === 0 ? firstInputRef : undefined}
                    type="text"
                    inputMode="decimal"
                    value={macros[key]}
                    onChange={(e) => setMacros((prev) => ({ ...prev, [key]: e.target.value }))}
                    aria-label={`${MACRO_LABELS[key]} en gramos`}
                    placeholder="0"
                    className={inputClass}
                  />
                  <div className="col-span-2 h-2 overflow-hidden rounded-full bg-[color:var(--bloomora-surface-3)]">
                    <div
                      className="h-full rounded-full bg-gradient-to-r from-[color:var(--bloomora-progress-from)] to-[color:var(--bloomora-progress-to)] transition-[width] duration-300"
                      style={{ width: `${pct}%` }}
                    />
                  </div>
                </div>
              )
            })}
          </div>
        )}

        <div className="grid grid-cols-2 gap-[0.8125rem]">
          <Button variant="secondary" size="lg" fullWidth onClick={onCancel}>
            Cancelar
          </Button>
          <Button size="lg" fullWidth disabled={!canSave} onClick={save}>
            <span className="inline-flex items-center gap-2">
              <GoalLineIcon name="check" className="size-[1.125rem]" />
              Guardar
            </span>
          </Button>
        </div>
        <p className="text-center text-xs font-semibold text-[color:var(--bloomora-text-muted)]">
          Con cualquier cantidad mayor que 0 el día cuenta. Cancelar no marca nada.
        </p>
      </div>
    </>,
    document.body,
  )
}
