// Bloomora · Envía los avisos Web Push que vencen en los próximos segundos.
// La despierta pg_cron (push_dispatch_tick). Desplegar con "Verify JWT" APAGADO.
import { createClient } from 'npm:@supabase/supabase-js@2'
import webpush from 'npm:web-push@3.6.7'

declare const EdgeRuntime: { waitUntil(p: Promise<unknown>): void }

const SUPABASE_URL = Deno.env.get('SUPABASE_URL') ?? ''
const SERVICE_ROLE = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY') ?? ''
const VAPID_PUBLIC = Deno.env.get('VAPID_PUBLIC_KEY') ?? ''
const VAPID_PRIVATE = Deno.env.get('VAPID_PRIVATE_KEY') ?? ''
const VAPID_SUBJECT = Deno.env.get('VAPID_SUBJECT') ?? 'mailto:bloomora@example.com'
const CRON_SECRET = Deno.env.get('PUSH_CRON_SECRET') ?? ''
const WINDOW_SECONDS = 15

webpush.setVapidDetails(VAPID_SUBJECT, VAPID_PUBLIC, VAPID_PRIVATE)
const sb = createClient(SUPABASE_URL, SERVICE_ROLE, { auth: { persistSession: false } })

type Due = {
  id: string
  send_at: string
  title: string
  body: string
  tag: string
  url: string
  endpoint: string
  p256dh: string
  auth: string
}

const sleep = (ms: number) => new Promise((r) => setTimeout(r, ms))

async function sendOne(item: Due): Promise<void> {
  const wait = new Date(item.send_at).getTime() - Date.now()
  if (wait > 0) await sleep(wait)

  // ¿Se canceló (pausa/stop) mientras esperábamos?
  const { data: row } = await sb
    .from('scheduled_notifications')
    .select('status')
    .eq('id', item.id)
    .maybeSingle()
  if (!row || row.status !== 'sending') return

  try {
    await webpush.sendNotification(
      { endpoint: item.endpoint, keys: { p256dh: item.p256dh, auth: item.auth } },
      JSON.stringify({ title: item.title, body: item.body, tag: item.tag, url: item.url }),
      { TTL: 60, urgency: 'high' },
    )
    await sb
      .from('scheduled_notifications')
      .update({ status: 'sent', sent_at: new Date().toISOString() })
      .eq('id', item.id)
      .eq('status', 'sending')
  } catch (err) {
    const e = err as { statusCode?: number; body?: string; message?: string }
    if (e.statusCode === 404 || e.statusCode === 410) {
      await sb.from('push_subscriptions').delete().eq('endpoint', item.endpoint)
    }
    await sb
      .from('scheduled_notifications')
      .update({ status: 'failed', error: String(e.body ?? e.message ?? err).slice(0, 500) })
      .eq('id', item.id)
  }
}

Deno.serve(async (req) => {
  if (!CRON_SECRET || req.headers.get('x-cron-secret') !== CRON_SECRET) {
    return new Response('unauthorized', { status: 401 })
  }
  const { data, error } = await sb.rpc('push_claim_due', { p_window_seconds: WINDOW_SECONDS })
  if (error) return new Response(error.message, { status: 500 })
  const items = (data ?? []) as Due[]
  EdgeRuntime.waitUntil(Promise.all(items.map(sendOne)))
  return Response.json({ claimed: items.length }, { status: 202 })
})
