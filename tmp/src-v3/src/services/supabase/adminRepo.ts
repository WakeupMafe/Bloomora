import { requireSupabase } from '@/services/supabase/typedClient'

export type AdminSummary = {
  total_users: number
  new_7d: number
  active_7d: number
  tasks: number
  goals: number
  lists: number
  notes: number
  flashcards: number
}

export type AdminUserRow = {
  total_count: number
  display_name: string
  cedula_masked: string
  phone_masked: string
  has_password: boolean
  created_at: string | null
  last_sign_in_at: string | null
  last_activity_at: string | null
  tasks_count: number
  goals_count: number
  lists_count: number
  notes_count: number
  flashcards_count: number
  tabatas_count: number
}

export async function fetchIsAdmin(): Promise<boolean> {
  const { data, error } = await requireSupabase().rpc('admin_is_admin')
  if (error) return false
  return data === true
}

export async function fetchAdminSummary(): Promise<AdminSummary> {
  const { data, error } = await requireSupabase().rpc('admin_summary')
  if (error) throw new Error(error.message)
  return data as AdminSummary
}

export async function fetchAdminUsers(args: {
  limit: number
  offset: number
  search: string
}): Promise<AdminUserRow[]> {
  const { data, error } = await requireSupabase().rpc('admin_list_users', {
    p_limit: args.limit,
    p_offset: args.offset,
    p_search: args.search.trim() === '' ? null : args.search.trim(),
  })
  if (error) throw new Error(error.message)
  return (data ?? []) as AdminUserRow[]
}

export type AdminUserPlanRow = {
  user_id: string
  display_name: string
  cedula_masked: string
  phone_masked: string
  is_pro: boolean
  pro_until: string | null
}

export async function fetchAdminUserPlans(): Promise<AdminUserPlanRow[]> {
  const { data, error } = await requireSupabase().rpc('admin_list_user_plans')
  if (error) throw new Error(error.message)
  return (data ?? []) as AdminUserPlanRow[]
}

export async function setAdminUserPro(args: {
  userId: string
  enable: boolean
  days?: number
}): Promise<void> {
  const { error } = await requireSupabase().rpc('admin_set_user_pro', {
    p_user_id: args.userId,
    p_enable: args.enable,
    p_days: args.days ?? 30,
  })
  if (error) throw new Error(error.message)
}
