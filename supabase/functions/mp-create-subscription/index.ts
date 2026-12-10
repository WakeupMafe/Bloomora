import { createClient } from 'npm:@supabase/supabase-js@2'
import { CORS, isPlanId, json, MP_PLANS, mpFetch, userFromRequest } from '../_shared/mp.ts'

const SUPABASE_URL = Deno.env.get('SUPABASE_URL') ?? ''
const SERVICE_ROLE = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY') ?? ''
const ANON = Deno.env.get('SUPABASE_ANON_KEY') ?? ''
const APP_URL = (Deno.env.get('BLOOMORA_APP_URL') ?? '').replace(/\/+$/, '')

const admin = createClient(SUPABASE_URL, SERVICE_ROLE, {
  auth: { persistSession: false, autoRefreshToken: false },
})

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: CORS })
  if (req.method !== 'POST') return json({ error: 'method' }, 405)

  const { jwt, user } = await userFromRequest(admin, req)
  if (!user) return json({ error: 'unauthorized' }, 401)

  let body: Record<string, unknown> = {}
  try {
    body = await req.json()
  } catch {
    /* body vacío */
  }
  const plan = body.plan
  const payerEmail = String(body.payer_email ?? '').trim().toLowerCase()
  if (!isPlanId(plan)) return json({ error: 'bad_plan' })
  if (payerEmail.length > 120 || !/^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(payerEmail)) {
    return json({ error: 'bad_email' })
  }
  if (!APP_URL.startsWith('https://')) return json({ error: 'config' }, 500)

  // Asegura la fila (y la prueba) usando la identidad del propio usuario
  const userClient = createClient(SUPABASE_URL, ANON, {
    global: { headers: { Authorization: `Bearer ${jwt}` } },
    auth: { persistSession: false, autoRefreshToken: false },
  })
  const { error: planErr } = await userClient.rpc('my_plan')
  if (planErr) return json({ error: 'no_profile' })

  const { data: row, error: rowErr } = await admin
    .from('subscriptions')
    .select('external_ref, status, mp_preapproval_id, pending_created_at')
    .eq('user_id', user.id)
    .maybeSingle()
  if (rowErr || !row) return json({ error: 'no_profile' })
  if (row.status === 'authorized' && row.mp_preapproval_id) return json({ error: 'already_subscribed' })
  if (row.pending_created_at && Date.now() - new Date(row.pending_created_at).getTime() < 30_000) {
    return json({ error: 'too_many' })
  }

  const cfg = MP_PLANS[plan]
  const res = await mpFetch('/preapproval', {
    method: 'POST',
    body: JSON.stringify({
      reason: `Bloomora Pro ${cfg.label}`,
      external_reference: `bl:${row.external_ref}:${plan}`,
      payer_email: payerEmail,
      auto_recurring: {
        frequency: cfg.months,
        frequency_type: 'months',
        transaction_amount: cfg.amount,
        currency_id: 'COP',
      },
      back_url: `${APP_URL}/app/planes?mp=ok`,
      status: 'pending',
    }),
  })
  if (!res.ok) {
    console.warn('[mp-create-subscription] MP status', res.status)
    return json({ error: 'mp_error' })
  }
  const pre = (await res.json()) as { id?: string; init_point?: string }
  if (!pre.id || !pre.init_point) return json({ error: 'mp_error' })

  await admin
    .from('subscriptions')
    .update({
      pending_plan: plan,
      pending_preapproval_id: pre.id,
      pending_created_at: new Date().toISOString(),
      updated_at: new Date().toISOString(),
    })
    .eq('user_id', user.id)

  return json({ init_point: pre.init_point })
})
