// Bloomora · Envía los avisos Web Push (https://) y FCM (fcm:) que vencen en los próximos segundos.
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

// ── FCM HTTP v1 (APK Android): endpoints con forma "fcm:<token>" ──
const FCM_PREFIX = 'fcm:'
const FCM_PROJECT_ID = Deno.env.get('FCM_PROJECT_ID') ?? ''
const FCM_CLIENT_EMAIL = Deno.env.get('FCM_CLIENT_EMAIL') ?? ''
const FCM_PRIVATE_KEY = (Deno.env.get('FCM_PRIVATE_KEY') ?? '').replace(/\\n/g, '\n')
const FCM_CHANNEL_ID = 'bloomora_push_alerts'
const GOOGLE_TOKEN_URL = 'https://oauth2.googleapis.com/token'
const FCM_TOKEN_TTL_MS = 50 * 60_000

let fcmAccess: { token: Promise<string>; expiresAt: number } | null = null

function base64Url(data: string | Uint8Array): string {
  const bytes = typeof data === 'string' ? new TextEncoder().encode(data) : data
  let bin = ''
  for (const b of bytes) bin += String.fromCharCode(b)
  return btoa(bin).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '')
}

async function requestFcmAccessToken(): Promise<string> {
  if (!FCM_PROJECT_ID || !FCM_CLIENT_EMAIL || !FCM_PRIVATE_KEY) {
    throw new Error('Faltan secretos FCM_PROJECT_ID / FCM_CLIENT_EMAIL / FCM_PRIVATE_KEY')
  }
  const der = atob(
    FCM_PRIVATE_KEY.replace(/-----[^-]+-----/g, '').replace(/[^A-Za-z0-9+/=]/g, ''),
  )
  const key = await crypto.subtle.importKey(
    'pkcs8',
    Uint8Array.from(der, (c) => c.charCodeAt(0)),
    { name: 'RSASSA-PKCS1-v1_5', hash: 'SHA-256' },
    false,
    ['sign'],
  )
  const iat = Math.floor(Date.now() / 1000)
  const header = base64Url(JSON.stringify({ alg: 'RS256', typ: 'JWT' }))
  const claims = base64Url(
    JSON.stringify({
      iss: FCM_CLIENT_EMAIL,
      scope: 'https://www.googleapis.com/auth/firebase.messaging',
      aud: GOOGLE_TOKEN_URL,
      iat,
      exp: iat + 3600,
    }),
  )
  const unsigned = `${header}.${claims}`
  const signature = await crypto.subtle.sign(
    'RSASSA-PKCS1-v1_5',
    key,
    new TextEncoder().encode(unsigned),
  )
  const res = await fetch(GOOGLE_TOKEN_URL, {
    method: 'POST',
    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
    body: new URLSearchParams({
      grant_type: 'urn:ietf:params:oauth:grant-type:jwt-bearer',
      assertion: `${unsigned}.${base64Url(new Uint8Array(signature))}`,
    }),
  })
  const text = await res.text()
  // Sin statusCode a propósito: un fallo de OAuth no debe borrar suscripciones.
  if (!res.ok) throw new Error(`FCM OAuth ${res.status}: ${text}`)
  const token = (JSON.parse(text) as { access_token?: string }).access_token
  if (!token) throw new Error('FCM OAuth: respuesta sin access_token')
  return token
}

/** Cachea la promesa: varios envíos simultáneos comparten una sola petición OAuth. */
function getFcmAccessToken(): Promise<string> {
  if (fcmAccess && Date.now() < fcmAccess.expiresAt) return fcmAccess.token
  const entry = { token: requestFcmAccessToken(), expiresAt: Date.now() + FCM_TOKEN_TTL_MS }
  fcmAccess = entry
  entry.token.catch(() => {
    if (fcmAccess === entry) fcmAccess = null
  })
  return entry.token
}

async function sendFcm(item: Due): Promise<void> {
  const accessToken = await getFcmAccessToken()
  const res = await fetch(
    `https://fcm.googleapis.com/v1/projects/${FCM_PROJECT_ID}/messages:send`,
    {
      method: 'POST',
      headers: {
        Authorization: `Bearer ${accessToken}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        message: {
          token: item.endpoint.slice(FCM_PREFIX.length),
          data: { url: item.url, tag: item.tag },
          android: {
            priority: 'HIGH',
            ttl: '60s',
            notification: {
              title: item.title,
              body: item.body,
              tag: item.tag,
              channel_id: FCM_CHANNEL_ID,
              sound: 'default',
              default_vibrate_timings: true,
            },
          },
        },
      }),
    },
  )
  const body = await res.text()
  if (res.ok) return
  if (res.status === 401) fcmAccess = null

  let stale = res.status === 404
  try {
    const error = (
      JSON.parse(body) as {
        error?: { status?: string; details?: Array<{ errorCode?: string }> }
      }
    ).error
    stale ||=
      error?.status === 'NOT_FOUND' ||
      error?.status === 'UNREGISTERED' ||
      !!error?.details?.some((d) => d.errorCode === 'UNREGISTERED')
  } catch {
    /* respuesta no JSON */
  }
  // 404 = token obsoleto: sendOne borra la suscripción igual que con Web Push.
  throw Object.assign(new Error(`FCM ${res.status}`), {
    statusCode: stale ? 404 : res.status,
    body,
  })
}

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
    if (item.endpoint.startsWith(FCM_PREFIX)) {
      await sendFcm(item)
    } else {
      await webpush.sendNotification(
        { endpoint: item.endpoint, keys: { p256dh: item.p256dh, auth: item.auth } },
        JSON.stringify({ title: item.title, body: item.body, tag: item.tag, url: item.url }),
        { TTL: 60, urgency: 'high' },
      )
    }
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
