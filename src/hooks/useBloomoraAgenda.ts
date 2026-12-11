import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import type { AgendaSubtask, AgendaTask } from '@/data/dashboardMock'
import type { GoalMarkValue } from '@/features/goals/goalMeasure'
import {
  deleteAgendaSubtask,
  deleteAgendaTask,
  insertAgendaSubtask,
  insertAgendaTask,
  listAgendaTasks,
  listGoalIdsForTaskIds,
  listSubtasksForTaskIds,
  markLinkedGoalsDoneForDay,
  setAgendaSubtaskCompleted,
  updateAgendaSubtaskTitle,
  updateAgendaTask,
  type AgendaSubtaskRow,
  type AgendaTaskRow,
} from '@/services/supabase/agendaRepo'
import { mergeGoalDayMarkResults } from '@/features/goals/goalDayMarkState'
import { requireSupabase } from '@/services/supabase/typedClient'

function rowToAgendaTask(
  r: AgendaTaskRow,
  subtasks: AgendaSubtask[],
  goalIds: string[] = [],
): AgendaTask {
  return {
    id: String(r.id),
    title: r.title,
    startMin: r.start_min,
    endMin: r.end_min,
    completed: r.completed,
    subtasks,
    goalIds,
  }
}

export function useBloomoraAgenda(cedula: string | null, dayKey: string) {
  return useQuery({
    queryKey: ['agenda', cedula, dayKey],
    enabled: !!cedula && !!dayKey,
    queryFn: async (): Promise<AgendaTask[]> => {
      const sb = requireSupabase()
      const rows = await listAgendaTasks(sb, cedula!, dayKey)
      const taskIds = rows.map((r) => r.id)
      const [subRows, goalLinks] = await Promise.all([
        listSubtasksForTaskIds(sb, cedula!, taskIds),
        listGoalIdsForTaskIds(sb, cedula!, taskIds).catch(
          () => new Map<number, string[]>(),
        ),
      ])
      const byTask = new Map<number, AgendaSubtaskRow[]>()
      for (const s of subRows) {
        const arr = byTask.get(s.task_id) ?? []
        arr.push(s)
        byTask.set(s.task_id, arr)
      }
      return rows.map((r) => {
        const subs = byTask.get(r.id) ?? []
        const subtasks: AgendaSubtask[] = subs.map((s) => ({
          id: String(s.id),
          title: s.title,
          completed: s.status === 'completed',
        }))
        return rowToAgendaTask(r, subtasks, goalLinks.get(r.id) ?? [])
      })
    },
  })
}

export function useAgendaMutations(cedula: string | null, dayKey: string) {
  const qc = useQueryClient()
  const agendaQueryKey = ['agenda', cedula, dayKey] as const
  const invalidate = () =>
    void qc.invalidateQueries({ queryKey: agendaQueryKey })

  const toggle = useMutation({
    onMutate: async (vars: {
      id: string
      completed: boolean
      goalValues?: Record<string, GoalMarkValue>
    }) => {
      await qc.cancelQueries({ queryKey: agendaQueryKey })
      const previous = qc.getQueryData<AgendaTask[]>(agendaQueryKey)
      qc.setQueryData<AgendaTask[]>(agendaQueryKey, (curr = []) =>
        curr.map((task) =>
          task.id === vars.id ? { ...task, completed: vars.completed } : task,
        ),
      )
      return { previous }
    },
    mutationFn: async (vars: {
      id: string
      completed: boolean
      goalValues?: Record<string, GoalMarkValue>
    }) => {
      const sb = requireSupabase()
      const taskId = Number(vars.id)
      await updateAgendaTask(sb, taskId, dayKey, {
        completed: vars.completed,
      })
      if (vars.completed && cedula) {
        void markLinkedGoalsDoneForDay(sb, {
          userCedula: cedula,
          taskId,
          dayKey,
          values: vars.goalValues,
        })
          .then((results) => {
            mergeGoalDayMarkResults(qc, cedula, results)
          })
          .catch(() => {
            /* La tarea ya quedó hecha. Si una meta rechaza la fecha, no se revierte la agenda. */
          })
      }
    },
    onError: (_err, _vars, ctx) => {
      if (ctx?.previous) qc.setQueryData(agendaQueryKey, ctx.previous)
    },
    onSettled: () => {
      void qc.invalidateQueries({ queryKey: agendaQueryKey })
    },
  })

  const addTask = useMutation({
    mutationFn: async (vars: {
      title: string
      startMin: number
      endMin: number
      goalId?: string | null
    }) => {
      if (!cedula) throw new Error('Sin sesión')
      const taskId = await insertAgendaTask(requireSupabase(), {
        user_cedula: cedula,
        task_date: dayKey,
        title: vars.title,
        start_min: vars.startMin,
        end_min: vars.endMin,
        goal_id: vars.goalId ? Number(vars.goalId) : undefined,
      })
      return {
        id: String(taskId),
        title: vars.title,
        startMin: vars.startMin,
        endMin: vars.endMin,
        completed: false,
        subtasks: [],
        goalIds: vars.goalId ? [vars.goalId] : [],
      } satisfies AgendaTask
    },
    onSuccess: (createdTask) => {
      qc.setQueryData<AgendaTask[]>(agendaQueryKey, (curr = []) => {
        if (curr.some((task) => task.id === createdTask.id)) return curr
        return [...curr, createdTask]
      })
    },
    onSettled: () => {
      invalidate()
      void qc.invalidateQueries({ queryKey: ['goals', cedula] })
    },
  })

  const updateTask = useMutation({
    onMutate: async (vars: {
      id: string
      patch: Partial<{
        title: string
        start_min: number
        end_min: number
        completed: boolean
      }>
    }) => {
      await qc.cancelQueries({ queryKey: agendaQueryKey })
      const previous = qc.getQueryData<AgendaTask[]>(agendaQueryKey)
      qc.setQueryData<AgendaTask[]>(agendaQueryKey, (curr = []) =>
        curr.map((task) =>
          task.id === vars.id
            ? {
                ...task,
                title: vars.patch.title ?? task.title,
                startMin: vars.patch.start_min ?? task.startMin,
                endMin: vars.patch.end_min ?? task.endMin,
                completed: vars.patch.completed ?? task.completed,
              }
            : task,
        ),
      )
      return { previous }
    },
    mutationFn: async (vars: {
      id: string
      patch: Partial<{
        title: string
        start_min: number
        end_min: number
        completed: boolean
      }>
    }) => {
      await updateAgendaTask(requireSupabase(), Number(vars.id), dayKey, {
        title: vars.patch.title,
        start_min: vars.patch.start_min,
        end_min: vars.patch.end_min,
        completed: vars.patch.completed,
      })
    },
    onError: (_err, _vars, ctx) => {
      if (ctx?.previous) qc.setQueryData(agendaQueryKey, ctx.previous)
    },
    onSettled: () => {
      void qc.invalidateQueries({ queryKey: agendaQueryKey })
      void qc.invalidateQueries({ queryKey: ['rutinas-occ', cedula] })
    },
  })

  const removeTask = useMutation({
    onMutate: async (id: string) => {
      await qc.cancelQueries({ queryKey: agendaQueryKey })
      const previous = qc.getQueryData<AgendaTask[]>(agendaQueryKey)
      qc.setQueryData<AgendaTask[]>(agendaQueryKey, (curr = []) =>
        curr.filter((task) => task.id !== id),
      )
      return { previous }
    },
    mutationFn: async (id: string) => {
      await deleteAgendaTask(requireSupabase(), Number(id))
    },
    onError: (_err, _vars, ctx) => {
      if (ctx?.previous) qc.setQueryData(agendaQueryKey, ctx.previous)
    },
    onSuccess: invalidate,
  })

  const addSubtask = useMutation({
    onMutate: async (vars: { taskId: string; title: string }) => {
      await qc.cancelQueries({ queryKey: agendaQueryKey })
      const previous = qc.getQueryData<AgendaTask[]>(agendaQueryKey)
      const tempId = `temp-${Date.now()}`
      qc.setQueryData<AgendaTask[]>(agendaQueryKey, (curr = []) =>
        curr.map((task) =>
          task.id === vars.taskId
            ? {
                ...task,
                subtasks: [
                  ...task.subtasks,
                  { id: tempId, title: vars.title, completed: false },
                ],
              }
            : task,
        ),
      )
      return { previous, tempId }
    },
    mutationFn: async (vars: { taskId: string; title: string }) => {
      if (!cedula) throw new Error('Sin sesión')
      return insertAgendaSubtask(
        requireSupabase(),
        cedula,
        Number(vars.taskId),
        vars.title,
      )
    },
    onSuccess: (id, _vars, ctx) => {
      if (!ctx?.tempId) return
      const realId = String(id)
      qc.setQueryData<AgendaTask[]>(agendaQueryKey, (curr = []) =>
        curr.map((task) => ({
          ...task,
          subtasks: task.subtasks.map((sub) =>
            sub.id === ctx.tempId ? { ...sub, id: realId } : sub,
          ),
        })),
      )
    },
    onError: (_err, _vars, ctx) => {
      if (ctx?.previous) qc.setQueryData(agendaQueryKey, ctx.previous)
    },
    onSettled: () => {
      void qc.invalidateQueries({ queryKey: agendaQueryKey })
    },
  })

  const toggleSubtask = useMutation({
    onMutate: async (vars: { subtaskId: string; completed: boolean }) => {
      await qc.cancelQueries({ queryKey: agendaQueryKey })
      const previous = qc.getQueryData<AgendaTask[]>(agendaQueryKey)
      qc.setQueryData<AgendaTask[]>(agendaQueryKey, (curr = []) =>
        curr.map((task) => ({
          ...task,
          subtasks: task.subtasks.map((sub) =>
            sub.id === vars.subtaskId
              ? { ...sub, completed: vars.completed }
              : sub,
          ),
        })),
      )
      return { previous }
    },
    mutationFn: async (vars: { subtaskId: string; completed: boolean }) => {
      if (!cedula) throw new Error('Sin sesión')
      await setAgendaSubtaskCompleted(
        requireSupabase(),
        cedula,
        Number(vars.subtaskId),
        vars.completed,
      )
    },
    onError: (_err, _vars, ctx) => {
      if (ctx?.previous) qc.setQueryData(agendaQueryKey, ctx.previous)
    },
    onSettled: () => {
      void qc.invalidateQueries({ queryKey: agendaQueryKey })
    },
  })

  const removeSubtask = useMutation({
    onMutate: async (vars: { subtaskId: string }) => {
      await qc.cancelQueries({ queryKey: agendaQueryKey })
      const previous = qc.getQueryData<AgendaTask[]>(agendaQueryKey)
      qc.setQueryData<AgendaTask[]>(agendaQueryKey, (curr = []) =>
        curr.map((task) => ({
          ...task,
          subtasks: task.subtasks.filter((sub) => sub.id !== vars.subtaskId),
        })),
      )
      return { previous }
    },
    mutationFn: async (vars: { subtaskId: string }) => {
      if (!cedula) throw new Error('Sin sesión')
      await deleteAgendaSubtask(requireSupabase(), cedula, Number(vars.subtaskId))
    },
    onError: (_err, _vars, ctx) => {
      if (ctx?.previous) qc.setQueryData(agendaQueryKey, ctx.previous)
    },
    onSettled: () => {
      void qc.invalidateQueries({ queryKey: agendaQueryKey })
    },
  })

  const renameSubtask = useMutation({
    onMutate: async (vars: { subtaskId: string; title: string }) => {
      await qc.cancelQueries({ queryKey: agendaQueryKey })
      const previous = qc.getQueryData<AgendaTask[]>(agendaQueryKey)
      qc.setQueryData<AgendaTask[]>(agendaQueryKey, (curr = []) =>
        curr.map((task) => ({
          ...task,
          subtasks: task.subtasks.map((sub) =>
            sub.id === vars.subtaskId ? { ...sub, title: vars.title } : sub,
          ),
        })),
      )
      return { previous }
    },
    mutationFn: async (vars: { subtaskId: string; title: string }) => {
      if (!cedula) throw new Error('Sin sesión')
      await updateAgendaSubtaskTitle(
        requireSupabase(),
        cedula,
        Number(vars.subtaskId),
        vars.title,
      )
    },
    onError: (_err, _vars, ctx) => {
      if (ctx?.previous) qc.setQueryData(agendaQueryKey, ctx.previous)
    },
    onSettled: () => {
      void qc.invalidateQueries({ queryKey: agendaQueryKey })
    },
  })

  return {
    toggle,
    addTask,
    updateTask,
    removeTask,
    addSubtask,
    toggleSubtask,
    removeSubtask,
    renameSubtask,
  }
}
