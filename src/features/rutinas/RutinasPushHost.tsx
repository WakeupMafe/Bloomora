import { useEffect, useMemo, useRef } from 'react'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import { indexOccurrences } from '@/features/rutinas/rutinaRecurrence'
import { buildRutinaPushItems } from '@/features/rutinas/rutinaReminders'
import { useRutinaOccurrences, useRutinas } from '@/hooks/useRutinas'
import { enableBloomoraPush, schedulePushGroup } from '@/lib/push/bloomoraPush'
import { addDaysToDateKey, toDateKeyLocal } from '@/utils/agendaTime'

/** Programa avisos nativos/web de rutinas (día antes, mismo día, después, intradía). */
export function RutinasPushHost() {
  const { cedula } = useUserPhone()
  const todayKey = toDateKeyLocal(new Date())
  const toKey = addDaysToDateKey(todayKey, 8)
  const fromKey = addDaysToDateKey(todayKey, -2)
  const rutinasQuery = useRutinas(cedula)
  const occQuery = useRutinaOccurrences(cedula, fromKey, toKey)
  const lastSigRef = useRef<string | null>(null)

  const occMap = useMemo(
    () => indexOccurrences(occQuery.data ?? []),
    [occQuery.data],
  )

  useEffect(() => {
    if (!cedula) return
    if (!rutinasQuery.isSuccess || !occQuery.isSuccess) return
    const items = buildRutinaPushItems(rutinasQuery.data ?? [], occMap, new Date(), 7)
    const sig = JSON.stringify(
      items.map((i) => [i.sendAt, i.tag, i.body]).sort(),
    )
    if (sig === lastSigRef.current) return
    lastSigRef.current = sig
    void enableBloomoraPush().then(() => schedulePushGroup('rutinas', items))
  }, [
    cedula,
    rutinasQuery.isSuccess,
    rutinasQuery.data,
    occQuery.isSuccess,
    occMap,
  ])

  useEffect(() => {
    const onVis = () => {
      if (document.visibilityState === 'visible') lastSigRef.current = null
    }
    document.addEventListener('visibilitychange', onVis)
    return () => document.removeEventListener('visibilitychange', onVis)
  }, [])

  return null
}
