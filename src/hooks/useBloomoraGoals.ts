import { useCallback, useEffect, useMemo } from 'react'
import {
  useIsMutating,
  useMutation,
  useMutationState,
  useQuery,
  useQueryClient,
} from '@tanstack/react-query'
import type { MockGoalRow } from '@/data/dashboardMock'
import {
  goalsQueryKey,
  mergeGoalDayMarkResult,
  pendingGoalDayVars,
  withGoalDay,
  type GoalDayMutationVars,
} from '@/features/goals/goalDayMarkState'
import { useBloomoraToast } from '@/contexts/BloomoraToastContext'
import { startHealthStepsAutoSync, stopHealthStepsAutoSync } from '@/lib/health/nativeHealthSteps'
import { messageFromSupabaseError } from '@/lib/supabaseError'
import { startGoalWidgetThemeSync, syncGoalWidgetSnapshot } from '@/lib/widgets/nativeGoalWidget'
import { dbGoalToUi } from '@/services/supabase/goalMappers'
import { goalDateKey, goalMeasureFromRow } from '@/features/goals/goalMeasure'
import { monthKey } from '@/features/goals/goalTrackerUtils'
import {
  defaultMarksSince,
  earliestGoalMonth,
  fetchGoalMarkStats,
  fetchMarksByUser,
  goalMarkDateIso,
  groupMarksByGoal,
  groupMarkValuesByGoal,
  setGoalDayMark,
  type SetGoalDayMarkResult,
} from '@/services/supabase/goalMarksRepo'
import {
  deleteGoal,
  deleteGoalsByCedula,
  insertGoal,
  listGoals,
  updateGoalFields,
  updateGoalTrackerColor,
} from '@/services/supabase/goalsRepo'
import { requireSupabase } from '@/services/supabase/typedClient'

export function useBloomoraGoals(cedula: string | null) {
  const qc = useQueryClient()
  useEffect(() => startGoalWidgetThemeSync(), [])
  const query = useQuery({
    queryKey: goalsQueryKey(cedula),
    enabled: !!cedula,
    staleTime: 120_000,
    queryFn: async (): Promise<MockGoalRow[]> => {
      const sb = requireSupabase()
      const c = cedula!
      const since = defaultMarksSince()
      const [goals, recentMarks, stats] = await Promise.all([
        listGoals(sb, c),
        fetchMarksByUser(sb, c, since),
        fetchGoalMarkStats(sb, c),
      ])
      const oldest = earliestGoalMonth(goals)
      const marks =
        oldest && oldest < since
          ? (await fetchMarksByUser(sb, c, oldest, since)).concat(recentMarks)
          : recentMarks
      const grouped = groupMarksByGoal(marks)
      const values = groupMarkValuesByGoal(marks)
      return goals.map((goal) =>
        dbGoalToUi(
          goal,
          grouped[String(goal.id)] ?? {},
          stats.get(Number(goal.id)),
          values[String(goal.id)],
        ),
      )
    },
  })

  /* APK: pasos de Health Connect al cargar las metas y al volver a primer plano. */
  const { isSuccess } = query
  useEffect(() => {
    if (!cedula) stopHealthStepsAutoSync()
    else if (isSuccess) startHealthStepsAutoSync(qc, cedula)
  }, [cedula, isSuccess, qc])

  return query
}

type SetGoalDayOpts = {
  onSuccess?: (data: SetGoalDayMarkResult) => void
  onError?: (err: unknown) => void
}

/**
 * Marca o desmarca un día. `mutationKey` incluye meta + día: un segundo toque
 * mientras esa celda sigue en vuelo se ignora (no deshace). `retry: 0`.
 */
export function useSetGoalDayMutation(cedula: string | null) {
  const qc = useQueryClient()
  const { showToast } = useBloomoraToast()
  const pendingCount = useIsMutating({
    mutationKey: ['set-goal-day', cedula ?? '__none__'],
  })

  const run = useCallback(
    (vars: GoalDayMutationVars, opts?: SetGoalDayOpts) => {
      if (!cedula) {
        const err = new Error('Sin sesión')
        opts?.onError?.(err)
        return Promise.reject(err)
      }
      const dayKey = `${vars.year}-${vars.monthIndex0}-${vars.day}`
      const mutationKey = ['set-goal-day', cedula, vars.goalId, dayKey]
      const inflight = qc.getMutationCache().findAll({
        mutationKey,
        status: 'pending',
      })
      if (inflight.length > 0) {
        return Promise.resolve(undefined as unknown as SetGoalDayMarkResult)
      }

      const key = goalsQueryKey(cedula)
      const before = qc
        .getQueryData<MockGoalRow[]>(key)
        ?.find((goal) => goal.id === vars.goalId)
      const wasMarked =
        before?.completedDaysByMonth?.[
          monthKey(vars.year, vars.monthIndex0)
        ]?.includes(vars.day) ?? false
      const previousValue =
        before?.dayValues?.[goalDateKey(vars.year, vars.monthIndex0, vars.day)] ?? null
      qc.setQueryData<MockGoalRow[]>(key, (curr) =>
        curr ? withGoalDay(curr, vars) : curr,
      )

      const mutation = qc.getMutationCache().build<
        SetGoalDayMarkResult,
        Error,
        GoalDayMutationVars,
        void
      >(qc, {
        mutationKey,
        retry: 0,
        gcTime: 60_000,
        mutationFn: async (v) =>
          setGoalDayMark(requireSupabase(), {
            goalId: Number(v.goalId),
            userCedula: cedula,
            date: goalMarkDateIso(v.year, v.monthIndex0, v.day),
            done: v.done,
            amount: v.value?.amount ?? null,
            macroAmounts: v.value?.macroAmounts ?? null,
          }),
        onMutate: async (v) => {
          await qc.cancelQueries({ queryKey: key })
          qc.setQueryData<MockGoalRow[]>(key, (curr) =>
            curr ? withGoalDay(curr, v) : curr,
          )
        },
        onError: (err, v) => {
          /* Vuelve al estado previo: corregir el monto de un día ya marcado no lo desmarca. */
          qc.setQueryData<MockGoalRow[]>(key, (curr) => {
            if (!curr) return curr
            const cleared = withGoalDay(curr, { ...v, done: false, value: null })
            return wasMarked
              ? withGoalDay(cleared, { ...v, done: true, value: previousValue })
              : cleared
          })
          showToast(messageFromSupabaseError(err))
          opts?.onError?.(err)
        },
        onSuccess: (data) => {
          const pending = pendingGoalDayVars(qc, cedula).filter(
            (item) =>
              !(
                item.goalId === vars.goalId &&
                item.year === vars.year &&
                item.monthIndex0 === vars.monthIndex0 &&
                item.day === vars.day
              ),
          )
          qc.setQueryData<MockGoalRow[]>(key, (curr) =>
            mergeGoalDayMarkResult(curr, data, pending),
          )
          void syncGoalWidgetSnapshot(
            qc.getQueryData<MockGoalRow[]>(key)?.find((goal) => goal.id === vars.goalId),
          )
          opts?.onSuccess?.(data)
        },
      })
      return mutation.execute(vars)
    },
    [cedula, qc, showToast],
  )

  const mutate = useCallback(
    (vars: GoalDayMutationVars, opts?: SetGoalDayOpts) => {
      void run(vars, opts).catch(() => {
        /* onError ya muestra el toast y revierte la celda */
      })
    },
    [run],
  )

  return { mutate, mutateAsync: run, isPending: pendingCount > 0 }
}

/** Días con una mutación en vuelo, por id de meta. */
export function usePendingGoalDays(cedula: string | null) {
  const vars = useMutationState({
    filters: {
      mutationKey: ['set-goal-day', cedula ?? '__none__'],
      status: 'pending',
    },
    select: (mutation) => mutation.state.variables as GoalDayMutationVars | undefined,
  })
  return useMemo(() => {
    const byGoal = new Map<string, number[]>()
    for (const item of vars) {
      if (!item?.goalId) continue
      const days = byGoal.get(item.goalId)
      if (days) days.push(item.day)
      else byGoal.set(item.goalId, [item.day])
    }
    return byGoal
  }, [vars])
}

function useGoalQueryTools(cedula: string | null) {
  const qc = useQueryClient()
  const { showToast } = useBloomoraToast()
  const key = goalsQueryKey(cedula)
  return { qc, showToast, key }
}

export function useUpdateGoalTrackerColorMutation(cedula: string | null) {
  const { qc, showToast, key } = useGoalQueryTools(cedula)
  return useMutation({
    mutationKey: ['goal-color', cedula],
    retry: 0,
    mutationFn: async (vars: { goalId: string; trackerColorId: string }) => {
      await updateGoalTrackerColor(
        requireSupabase(),
        Number(vars.goalId),
        vars.trackerColorId,
      )
    },
    onMutate: async (vars) => {
      await qc.cancelQueries({ queryKey: key })
      const previous = qc.getQueryData<MockGoalRow[]>(key)
      qc.setQueryData<MockGoalRow[]>(key, (curr) =>
        curr?.map((goal) =>
          goal.id === vars.goalId
            ? { ...goal, trackerColorId: vars.trackerColorId }
            : goal,
        ),
      )
      return { previous }
    },
    onError: (err, _vars, ctx) => {
      if (ctx?.previous) qc.setQueryData(key, ctx.previous)
      showToast(messageFromSupabaseError(err))
    },
  })
}

export function useDeleteGoalMutation(cedula: string | null) {
  const { qc, showToast, key } = useGoalQueryTools(cedula)
  return useMutation({
    mutationKey: ['goal-delete', cedula],
    retry: 0,
    mutationFn: async (goalId: string) => {
      await deleteGoal(requireSupabase(), Number(goalId))
    },
    onMutate: async (goalId) => {
      await qc.cancelQueries({ queryKey: key })
      const previous = qc.getQueryData<MockGoalRow[]>(key)
      qc.setQueryData<MockGoalRow[]>(key, (curr) =>
        curr?.filter((goal) => goal.id !== goalId),
      )
      return { previous }
    },
    onError: (err, _goalId, ctx) => {
      if (ctx?.previous) qc.setQueryData(key, ctx.previous)
      showToast(messageFromSupabaseError(err))
    },
  })
}

export function useClearGoalsMutation(cedula: string | null) {
  const { qc, showToast, key } = useGoalQueryTools(cedula)
  return useMutation({
    mutationKey: ['goal-clear', cedula],
    retry: 0,
    mutationFn: async () => {
      if (!cedula) throw new Error('Sin sesión')
      await deleteGoalsByCedula(requireSupabase(), cedula)
    },
    onMutate: async () => {
      await qc.cancelQueries({ queryKey: key })
      const previous = qc.getQueryData<MockGoalRow[]>(key)
      qc.setQueryData<MockGoalRow[]>(key, [])
      return { previous }
    },
    onError: (err, _vars, ctx) => {
      if (ctx?.previous) qc.setQueryData(key, ctx.previous)
      showToast(messageFromSupabaseError(err))
    },
  })
}

export function useInsertGoalMutation(cedula: string | null) {
  const qc = useQueryClient()
  return useMutation({
    mutationKey: ['goal-insert', cedula],
    retry: 0,
    mutationFn: async (fields: {
      title: string
      description?: string | null
      accent?: string
      variant?: string
      progress_label?: string | null
      percent_display?: number
      goal_type?: string
      target_value?: number | null
      current_value?: number
      unit?: string | null
      frequency?: string | null
      icon?: string | null
      start_date?: string | null
      end_date?: string | null
      tracker_color_id?: string | null
      reminder_enabled?: boolean
      reminder_time_min?: number | null
      reminder_days?: number[] | null
      reminder_sound?: string | null
      categoria?: string
      measure_kind?: 'check' | 'amount' | 'macros'
      measure_unit?: string | null
      daily_target?: number | null
      macro_targets?: Record<string, number> | null
      measure_direction?: 'min' | 'max'
    }) => {
      if (!cedula) throw new Error('Sin sesión')
      return insertGoal(requireSupabase(), cedula, fields)
    },
    onSuccess: () =>
      qc.invalidateQueries({ queryKey: goalsQueryKey(cedula), refetchType: 'all' }),
  })
}

type GoalFieldPatch = Partial<{
  title: string
  accent: string
  variant: string
  progress_label: string | null
  percent_display: number
  tracker_color_id: string | null
  prioridad: 'Alta' | 'Media' | 'Baja'
  reminder_enabled: boolean
  reminder_time_min: number | null
  reminder_days: number[] | null
  reminder_sound: string
  measure_kind: 'check' | 'amount' | 'macros'
  measure_unit: string | null
  daily_target: number | null
  measure_direction: 'min' | 'max'
}>

function applyGoalFieldPatch(goal: MockGoalRow, patch: GoalFieldPatch): MockGoalRow {
  const hasReminderPatch =
    patch.reminder_enabled !== undefined ||
    patch.reminder_time_min !== undefined ||
    patch.reminder_days !== undefined ||
    patch.reminder_sound !== undefined
  const hasMeasurePatch =
    patch.measure_kind !== undefined ||
    patch.measure_unit !== undefined ||
    patch.daily_target !== undefined ||
    patch.measure_direction !== undefined
  return {
    ...goal,
    ...(patch.title !== undefined ? { title: patch.title } : {}),
    ...(patch.accent !== undefined
      ? { accent: patch.accent as MockGoalRow['accent'] }
      : {}),
    ...(patch.variant !== undefined
      ? { variant: patch.variant as MockGoalRow['variant'] }
      : {}),
    ...(patch.progress_label !== undefined
      ? { label: patch.progress_label ?? undefined }
      : {}),
    ...(patch.percent_display !== undefined ? { percent: patch.percent_display } : {}),
    ...(patch.tracker_color_id !== undefined
      ? { trackerColorId: patch.tracker_color_id ?? undefined }
      : {}),
    ...(patch.prioridad !== undefined ? { prioridad: patch.prioridad } : {}),
    ...(hasReminderPatch
      ? {
          reminder: {
            enabled: patch.reminder_enabled ?? goal.reminder?.enabled ?? false,
            timeMin:
              patch.reminder_time_min !== undefined
                ? patch.reminder_time_min
                : (goal.reminder?.timeMin ?? null),
            days:
              patch.reminder_days !== undefined
                ? (patch.reminder_days ?? [])
                : (goal.reminder?.days ?? []),
            sound: patch.reminder_sound ?? goal.reminder?.sound ?? 'amanecer',
          },
        }
      : {}),
    ...(hasMeasurePatch
      ? {
          measure: goalMeasureFromRow({
            measure_kind: patch.measure_kind ?? goal.measure?.kind ?? 'check',
            measure_unit:
              patch.measure_unit !== undefined
                ? patch.measure_unit
                : (goal.measure?.unit ?? null),
            daily_target:
              patch.daily_target !== undefined
                ? patch.daily_target
                : (goal.measure?.dailyTarget ?? null),
            macro_targets: goal.measure?.macroTargets ?? null,
            measure_direction:
              patch.measure_direction ?? goal.measure?.direction ?? 'min',
          }),
        }
      : {}),
  }
}

export function useUpdateGoalFieldsMutation(cedula: string | null) {
  const { qc, showToast, key } = useGoalQueryTools(cedula)
  return useMutation({
    mutationKey: ['goal-fields', cedula],
    retry: 0,
    mutationFn: async (vars: { goalId: string; patch: GoalFieldPatch }) => {
      if (!cedula) throw new Error('Sin sesión')
      await updateGoalFields(
        requireSupabase(),
        Number(vars.goalId),
        vars.patch,
        cedula,
      )
    },
    onMutate: async (vars) => {
      await qc.cancelQueries({ queryKey: key })
      const previous = qc.getQueryData<MockGoalRow[]>(key)
      qc.setQueryData<MockGoalRow[]>(key, (curr) =>
        curr?.map((goal) =>
          goal.id === vars.goalId ? applyGoalFieldPatch(goal, vars.patch) : goal,
        ),
      )
      return { previous }
    },
    onError: (err, _vars, ctx) => {
      if (ctx?.previous) qc.setQueryData(key, ctx.previous)
      showToast(messageFromSupabaseError(err))
    },
    onSettled: () => qc.invalidateQueries({ queryKey: key }),
  })
}
