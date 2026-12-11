import { useEffect, useRef, useState } from 'react'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import { buildGoalSadPushItems } from '@/features/goals/goalSadReminders'
import { useBloomoraGoals } from '@/hooks/useBloomoraGoals'
import { schedulePushGroup } from '@/lib/push/bloomoraPush'

export function GoalSadPushHost() {
  const { cedula } = useUserPhone()
  const { data: goals = [], isSuccess } = useBloomoraGoals(cedula)
  const lastPushSigRef = useRef<string | null>(null)
  const [visTick, setVisTick] = useState(0)

  useEffect(() => {
    if (!cedula) return
    if (!isSuccess) return
    const items = buildGoalSadPushItems(goals, new Date())
    const sig = JSON.stringify(
      items.map((i) => [i.sendAt, i.body, i.tag]).sort(),
    )
    if (sig === lastPushSigRef.current) return
    lastPushSigRef.current = sig
    void schedulePushGroup('goals-sad', items)
  }, [cedula, isSuccess, goals, visTick])

  useEffect(() => {
    const onVis = () => {
      if (document.visibilityState !== 'visible') return
      lastPushSigRef.current = null
      setVisTick((n) => n + 1)
    }
    document.addEventListener('visibilitychange', onVis)
    return () => document.removeEventListener('visibilitychange', onVis)
  }, [])

  return null
}
