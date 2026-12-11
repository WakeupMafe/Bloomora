import { createClient } from 'npm:@supabase/supabase-js@2'
import { applyPreapproval, CORS, json, mpFetch, userFromRequest, type MpPreapproval } from '../_shared/mp.ts'

const admin = createClient(
  Deno.env.get('SUPABASE_URL') ?? '',
  Deno.env.get('SUPABASE_SERVICE_ROLE_KEY') ?? '',
  { auth: { persistSession: false, autoRefreshToken: false } },
)

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: CORS })
  if (req.method !== 'POST') return json({ error: 'method' }, 405)

  const { user } = await userFromRequest(admin, req)
  if (!user) return json({ error: 'unauthorized' }, 401)

  const { data: row } = await admin
    .from('subscriptions')
    .select('mp_preapproval_id, status')
    .eq('user_id', user.id)
    .maybeSingle()
  if (!row?.mp_preapproval_id || !['authorized', 'paused'].includes(String(row.status))) {
    return json({ error: 'no_subscription' })
  }

  const id = encodeURIComponent(String(row.mp_preapproval_id))
  const put = await mpFetch(`/preapproval/${id}`, {
    method: 'PUT',
    body: JSON.stringify({ status: 'canceled' }),
  })
  if (!put.ok) {
    console.warn('[mp-cancel-subscription] MP status', put.status)
    return json({ error: 'mp_error' })
  }

  const get = await mpFetch(`/preapproval/${id}`)
  if (get.ok) await applyPreapproval(admin, (await get.json()) as MpPreapproval)

  const { data: after } = await admin
    .from('subscriptions')
    .select('status, current_period_end')
    .eq('user_id', user.id)
    .maybeSingle()
  return json({ ok: true, status: after?.status ?? null, current_period_end: after?.current_period_end ?? null })
})
