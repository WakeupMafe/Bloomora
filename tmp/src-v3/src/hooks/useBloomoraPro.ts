import { useCallback, useEffect, useState } from 'react'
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
  | 'routines'

export const FREE_LIMITS = {
  goals: 2,
  lists: 3,
  notes: 1,
  routines: 2,
} as const

const PREVIEW_FREE_KEY = 'bloomora_admin_preview_free'
const PREVIEW_FREE_EVENT = 'bloomora-pro-preview-change'

function readPreviewFree(): boolean {
  try {
    return window.sessionStorage.getItem(PREVIEW_FREE_KEY) === '1'
  } catch {
    return false
  }
}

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
  const [previewFree, setPreviewFreeState] = useState<boolean>(readPreviewFree)

  useEffect(() => {
    const sync = () => setPreviewFreeState(readPreviewFree())
    window.addEventListener(PREVIEW_FREE_EVENT, sync)
    return () => window.removeEventListener(PREVIEW_FREE_EVENT, sync)
  }, [])

  const setPreviewFree = useCallback((next: boolean) => {
    try {
      if (next) window.sessionStorage.setItem(PREVIEW_FREE_KEY, '1')
      else window.sessionStorage.removeItem(PREVIEW_FREE_KEY)
    } catch {
      /* sin sessionStorage */
    }
    setPreviewFreeState(next)
    window.dispatchEvent(new Event(PREVIEW_FREE_EVENT))
  }, [])

  const { data: hasPaidPro, isLoading: planLoading } = useQuery({
    queryKey: ['pro', 'my-plan', cedula],
    queryFn: fetchHasPaidPro,
    enabled: Boolean(cedula) && isAdmin !== true,
    staleTime: 5 * 60 * 1000,
    retry: false,
  })

  const admin = isAdmin === true
  const simulatedFree = admin && previewFree

  return {
    isPro: simulatedFree ? false : admin || hasPaidPro === true,
    isAdmin: admin,
    previewFree: simulatedFree,
    setPreviewFree,
    isLoading: adminLoading || (!admin && planLoading),
  }
}
