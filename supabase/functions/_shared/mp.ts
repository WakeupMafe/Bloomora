import type { SupabaseClient } from 'npm:@supabase/supabase-js@2'

export type PlanId = 'monthly' | 'quarterly' | 'yearly'

export const MP_PLANS: Record<PlanId, { months: number; amount: number; label: string }> = {
  monthly: { months: 1, amount: 9000, label: 'Mensual' },
  quarterly: { months: 3, amount: 24000, label: 'Trimestral' },
  yearly: { months: 12, amount: 88000, label: 'Anual' },
}

export function isPlanId(v: unknown): v is PlanId {
  return v === 'monthly' || v === 'quarterly' || v === 'yearly'
}

export const CORS = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS',
}

export function json(body: unknown, status = 200): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...CORS, 'Content-Type': 'application/json' },
  })
}

export async function mpFetch(path: string, init: RequestInit = {}): Promise<Response> {
  const token = Deno.env.get('MP_ACCESS_TOKEN') ?? ''
  return await fetch(`https://api.mercadopago.com${path}`, {
    ...init,
    headers: {
      Authorization: `Bearer ${token}`,
      'Content-Type': 'application/json',
    },
  })
}

export type MpPreapproval = {
  id?: string
  status?: string
  external_reference?: string
  next_payment_date?: string | null
  last_modified?: string | null
  auto_recurring?: {
    frequency?: number | string
    frequency_type?: string
    transaction_amount?: number | string
    currency_id?: string
  }
}

export function parseExternalRef(v: unknown): { ref: string; plan: PlanId } | null {
  const m = /^bl:([0-9a-f-]{36}):(monthly|quarterly|yearly)$/.exec(String(v ?? ''))
  return m ? { ref: m[1], plan: m[2] as PlanId } : null
}

function matchesPlan(p: MpPreapproval, plan: PlanId): boolean {
  const ar = p.auto_recurring ?? {}
  const cfg = MP_PLANS[plan]
  return (
    ar.currency_id === 'COP' &&
    Number(ar.transaction_amount) === cfg.amount &&
    Number(ar.frequency) === cfg.months &&
    ar.frequency_type === 'months'
  )
}

/** Aplica en BD una suscripción leída DIRECTO de la API de MP (nunca del body del webhook). */
export async function applyPreapproval(admin: SupabaseClient, p: MpPreapproval): Promise<string> {
  const ext = parseExternalRef(p.external_reference)
  if (!ext || !p.id) return 'bad_ref'
  if (!matchesPlan(p, ext.plan)) return 'plan_mismatch'
  const { data, error } = await admin.rpc('subscription_apply_mp', {
    p_ref: ext.ref,
    p_plan: ext.plan,
    p_preapproval_id: String(p.id),
    p_status: String(p.status ?? ''),
    p_next_payment: p.next_payment_date ?? null,
    p_last_modified: p.last_modified ?? null,
  })
  if (error) throw new Error('db_error')
  return String(data)
}

export async function userFromRequest(admin: SupabaseClient, req: Request) {
  const jwt = (req.headers.get('Authorization') ?? '').replace(/^Bearer\s+/i, '')
  if (!jwt) return { jwt: '', user: null }
  const { data, error } = await admin.auth.getUser(jwt)
  const user = data?.user ?? null
  if (error || !user || user.is_anonymous) return { jwt: '', user: null }
  return { jwt, user }
}
