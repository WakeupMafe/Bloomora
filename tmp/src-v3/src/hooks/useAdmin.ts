import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import {
  fetchAdminSummary,
  fetchAdminUserPlans,
  fetchAdminUsers,
  fetchIsAdmin,
  setAdminUserPro,
} from '@/services/supabase/adminRepo'

export function useIsAdmin() {
  const { cedula } = useUserPhone()
  return useQuery({
    queryKey: ['admin', 'is-admin', cedula],
    queryFn: fetchIsAdmin,
    enabled: Boolean(cedula),
    staleTime: 5 * 60 * 1000,
    retry: false,
  })
}

export function useAdminSummary(enabled: boolean) {
  return useQuery({
    queryKey: ['admin', 'summary'],
    queryFn: fetchAdminSummary,
    enabled,
    staleTime: 30 * 1000,
    retry: false,
  })
}

export function useAdminUsers(
  args: { limit: number; offset: number; search: string },
  enabled: boolean,
) {
  return useQuery({
    queryKey: ['admin', 'users', args.limit, args.offset, args.search],
    queryFn: () => fetchAdminUsers(args),
    enabled,
    staleTime: 30 * 1000,
    retry: false,
  })
}

export function useAdminUserPlans(enabled: boolean) {
  return useQuery({
    queryKey: ['admin', 'user-plans'],
    queryFn: fetchAdminUserPlans,
    enabled,
    staleTime: 30 * 1000,
    retry: false,
  })
}

export function useSetAdminUserPro() {
  const qc = useQueryClient()
  return useMutation({
    mutationFn: setAdminUserPro,
    onSuccess: () => {
      void qc.invalidateQueries({ queryKey: ['admin', 'user-plans'] })
    },
  })
}
