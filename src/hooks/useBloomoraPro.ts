import { useQuery } from '@tanstack/react-query'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import { useIsAdmin } from '@/hooks/useAdmin'
import { requireSupabase } from '@/services/supabase/typedClient'

export type ProFeatureKey =
  | 'flashcards'
  | 'tabata'
  | 'goals'
  | 'lists'
  | 'notes'

export const FREE_LIMITS = {
  goals: 2,
  lists: 3,
  notes: 1,
} as const

function isActivePlanPayload(data: unknown): boolean {
  if (data === true) return true
  if (!data || typeof data !== 'object') return false
  const row = Array.isArray(data) ? data[0] : data
  if (!row || typeof row !== 'object') return false
  const r = row as Record<string, unknown>
  if (r.is_pro === true || r.pro === true || r.active === true) return true
  if (r.status === 'authorized') return true
  const plan = typeof r.plan === 'string' ? r.plan.toLowerCase() : ''
  return (
    plan === 'monthly' ||
    plan === 'quarterly' ||
    plan === 'yearly' ||
    plan === 'pro'
  )
}

async function fetchHasPaidPro(): Promise<boolean> {
  const { data, error } = await requireSupabase().rpc('my_plan')
  if (error) return false
  return isActivePlanPayload(data)
}

export function useBloomoraPro() {
  const { cedula } = useUserPhone()
  const { data: isAdmin, isLoading: adminLoading } = useIsAdmin()
  const { data: hasPaidPro, isLoading: planLoading } = useQuery({
    queryKey: ['pro', 'my-plan', cedula],
    queryFn: fetchHasPaidPro,
    enabled: Boolean(cedula) && isAdmin !== true,
    staleTime: 5 * 60 * 1000,
    retry: false,
  })

  return {
    isPro: isAdmin === true || hasPaidPro === true,
    isAdmin: isAdmin === true,
    isLoading: adminLoading || (isAdmin !== true && planLoading),
  }
}
