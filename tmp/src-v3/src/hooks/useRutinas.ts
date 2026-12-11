import { useEffect, useRef } from 'react'
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import {
  indexOccurrences,
  occurrenceMapKey,
  occursOn,
} from '@/features/rutinas/rutinaRecurrence'
import { requireExistingProfileByCedula } from '@/services/supabase/profilesRepo'
import {
  deleteRutina,
  insertRutina,
  listRutinaOccurrences,
  listRutinas,
  sendRutinaToHoy,
  setRutinaOccurrenceStatus,
  updateRutina,
} from '@/services/supabase/rutinasRepo'
import { requireSupabase } from '@/services/supabase/typedClient'
import type {
  RutinaInput,
  RutinaOccurrenceRow,
  RutinaOccurrenceStatus,
  RutinaRow,
} from '@/types/rutinas'

export function useRutinas(cedula: string | null) {
  return useQuery({
    queryKey: ['rutinas', cedula],
    enabled: !!cedula,
    queryFn: () => listRutinas(requireSupabase(), cedula!),
  })
}

export function useRutinaOccurrences(
  cedula: string | null,
  fromKey: string,
  toKey: string,
) {
  return useQuery({
    queryKey: ['rutinas-occ', cedula, fromKey, toKey],
    enabled: !!cedula,
    queryFn: () => listRutinaOccurrences(requireSupabase(), cedula!, fromKey, toKey),
  })
}

export function useRutinaMutations(cedula: string | null) {
  const qc = useQueryClient()

  const invalidateRutinas = () => {
    void qc.invalidateQueries({ queryKey: ['rutinas', cedula] })
    void qc.invalidateQueries({ queryKey: ['rutinas-occ', cedula] })
  }
  const invalidateWithAgenda = () => {
    invalidateRutinas()
    void qc.invalidateQueries({ queryKey: ['agenda', cedula] })
  }

  const createRutina = useMutation({
    mutationFn: async (input: RutinaInput) => {
      if (!cedula) throw new Error('Sin sesión')
      const sb = requireSupabase()
      await requireExistingProfileByCedula(sb, cedula)
      return insertRutina(sb, cedula, input)
    },
    onSuccess: invalidateRutinas,
  })

  const editRutina = useMutation({
    mutationFn: (vars: { id: number; patch: Partial<RutinaInput> }) =>
      updateRutina(requireSupabase(), vars.id, vars.patch),
    onSuccess: invalidateRutinas,
  })

  const removeRutina = useMutation({
    mutationFn: (id: number) => deleteRutina(requireSupabase(), id),
    onSuccess: invalidateRutinas,
  })

  const setStatus = useMutation({
    mutationFn: (vars: {
      activityId: number
      occurrenceDate: string
      status: RutinaOccurrenceStatus
    }) => {
      if (!cedula) throw new Error('Sin sesión')
      return setRutinaOccurrenceStatus(requireSupabase(), cedula, vars)
    },
    onSuccess: invalidateWithAgenda,
  })

  const sendToHoy = useMutation({
    mutationFn: (vars: { rutina: RutinaRow; occurrenceDate: string; dayKey: string }) => {
      if (!cedula) throw new Error('Sin sesión')
      return sendRutinaToHoy(requireSupabase(), cedula, vars)
    },
    onSuccess: invalidateWithAgenda,
  })

  return { createRutina, editRutina, removeRutina, setStatus, sendToHoy }
}

const autoStorageKey = (dayKey: string) => `bloomora:rutinas-auto:${dayKey}`

/**
 * Al abrir Hoy: crea la tarea de las rutinas con `auto_to_hoy` que tocan hoy.
 * Cada rutina se intenta una sola vez por día (si la borras de Hoy, no reaparece).
 */
export function useAutoRutinasToHoy(
  cedula: string | null,
  rutinas: RutinaRow[] | undefined,
  occurrences: RutinaOccurrenceRow[] | undefined,
  todayKey: string,
) {
  const qc = useQueryClient()
  const runningRef = useRef(false)

  useEffect(() => {
    if (!cedula || !rutinas || !occurrences || runningRef.current) return

    let attempted = new Set<number>()
    try {
      const raw = localStorage.getItem(autoStorageKey(todayKey))
      attempted = new Set((raw ? (JSON.parse(raw) as number[]) : []).map(Number))
    } catch {
      attempted = new Set()
    }

    const occMap = indexOccurrences(occurrences)
    const pending = rutinas.filter((r) => {
      if (!r.auto_to_hoy || attempted.has(r.id) || !occursOn(r, todayKey)) return false
      const occ = occMap.get(occurrenceMapKey(r.id, todayKey))
      return occ?.task_id == null && occ?.status !== 'done' && occ?.status !== 'skipped'
    })
    if (pending.length === 0) return

    runningRef.current = true
    void (async () => {
      const sb = requireSupabase()
      for (const r of pending) {
        try {
          await sendRutinaToHoy(sb, cedula, {
            rutina: r,
            occurrenceDate: todayKey,
            dayKey: todayKey,
          })
        } catch (err) {
          console.warn('[rutinas] no se pudo llevar a Hoy', err)
        }
        attempted.add(r.id)
      }
      try {
        localStorage.setItem(autoStorageKey(todayKey), JSON.stringify([...attempted]))
      } catch {
        /* ignore */
      }
      runningRef.current = false
      void qc.invalidateQueries({ queryKey: ['rutinas-occ', cedula] })
      void qc.invalidateQueries({ queryKey: ['agenda', cedula] })
    })()
  }, [cedula, rutinas, occurrences, todayKey, qc])
}
