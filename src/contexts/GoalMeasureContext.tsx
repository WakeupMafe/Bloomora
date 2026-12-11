import {
  createContext,
  useCallback,
  useContext,
  useMemo,
  useRef,
  useState,
  type ReactNode,
} from 'react'
import type { MockGoalRow } from '@/data/dashboardMock'
import { GoalMeasureSheet } from '@/features/goals/GoalMeasureSheet'
import {
  needsMeasure,
  todayDateKey,
  type GoalMarkValue,
} from '@/features/goals/goalMeasure'

type Pending = {
  goal: MockGoalRow
  initial: GoalMarkValue | null
  dateLabel: string
  resolve: (value: GoalMarkValue | null) => void
}

type GoalMeasureContextValue = {
  /**
   * C11: pide cantidad o macros del día. Metas «Cumplí / no cumplí» resuelven
   * al instante con valores vacíos. `null` = canceló (no marcar nada).
   */
  askMeasure: (
    goal: MockGoalRow,
    opts?: { dateKey?: string },
  ) => Promise<GoalMarkValue | null>
}

const EMPTY_VALUE: GoalMarkValue = { amount: null, macroAmounts: null }

const GoalMeasureContext = createContext<GoalMeasureContextValue | null>(null)

function labelForDate(dateKey: string): string {
  const now = new Date()
  if (dateKey === todayDateKey(now)) return 'hoy'
  const y = new Date(now.getFullYear(), now.getMonth(), now.getDate() - 1)
  if (dateKey === todayDateKey(y)) return 'ayer'
  const [yy, mm, dd] = dateKey.split('-').map(Number)
  const d = new Date(yy ?? 0, (mm ?? 1) - 1, dd ?? 1)
  return `el ${d.toLocaleDateString('es', { day: 'numeric', month: 'short' })}`
}

export function GoalMeasureProvider({ children }: { children: ReactNode }) {
  const [active, setActive] = useState<Pending | null>(null)
  const queueRef = useRef<Pending[]>([])

  const askMeasure = useCallback(
    (goal: MockGoalRow, opts?: { dateKey?: string }) => {
      if (!needsMeasure(goal)) return Promise.resolve(EMPTY_VALUE)
      const dateKey = opts?.dateKey ?? todayDateKey()
      return new Promise<GoalMarkValue | null>((resolve) => {
        const item: Pending = {
          goal,
          initial: goal.dayValues?.[dateKey] ?? null,
          dateLabel: labelForDate(dateKey),
          resolve,
        }
        setActive((current) => {
          if (!current) return item
          queueRef.current.push(item)
          return current
        })
      })
    },
    [],
  )

  const finish = useCallback(
    (value: GoalMarkValue | null) => {
      if (!active) return
      active.resolve(value)
      setActive(queueRef.current.shift() ?? null)
    },
    [active],
  )

  const onCancel = useCallback(() => finish(null), [finish])
  const value = useMemo(() => ({ askMeasure }), [askMeasure])

  return (
    <GoalMeasureContext.Provider value={value}>
      {children}
      <GoalMeasureSheet
        goal={active?.goal ?? null}
        initial={active?.initial ?? null}
        dateLabel={active?.dateLabel ?? 'hoy'}
        onSave={(v) => finish(v)}
        onCancel={onCancel}
      />
    </GoalMeasureContext.Provider>
  )
}

export function useGoalMeasure(): GoalMeasureContextValue {
  const ctx = useContext(GoalMeasureContext)
  if (!ctx) {
    throw new Error('useGoalMeasure debe usarse dentro de GoalMeasureProvider')
  }
  return ctx
}
