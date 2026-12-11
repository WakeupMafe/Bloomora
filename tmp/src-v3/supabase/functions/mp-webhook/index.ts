import { createClient } from 'npm:@supabase/supabase-js@2'
import { applyPreapproval, mpFetch, type MpPreapproval } from '../_shared/mp.ts'

const admin = createClient(
  Deno.env.get('SUPABASE_URL') ?? '',
  Deno.env.get('SUPABASE_SERVICE_ROLE_KEY') ?? '',
  { auth: { persistSession: false, autoRefreshToken: false } },
)

async function hmacHex(secret: string, msg: string): Promise<string> {
  const enc = new TextEncoder()
  const key = await crypto.subtle.importKey('raw', enc.encode(secret), { name: 'HMAC', hash: 'SHA-256' }, false, ['sign'])
  const sig = await crypto.subtle.sign('HMAC', key, enc.encode(msg))
  return [...new Uint8Array(sig)].map((b) => b.toString(16).padStart(2, '0')).join('')
}

function safeEqual(a: string, b: string): boolean {
  if (a.length !== b.length) return false
  let r = 0
  for (let i = 0; i < a.length; i++) r |= a.charCodeAt(i) ^ b.charCodeAt(i)
  return r === 0
}

/** Igual al validador oficial del SDK: "id:<data.id>;request-id:<x-request-id>;ts:<ts>;" */
async function validSignature(xSig: string, xReq: string, dataId: string): Promise<boolean> {
  const secret = Deno.env.get('MP_WEBHOOK_SECRET') ?? ''
  if (!secret || !xSig) return false
  let ts = ''
  let v1 = ''
  for (const part of xSig.split(',')) {
    const i = part.indexOf('=')
    if (i < 0) continue
    const k = part.slice(0, i).trim().toLowerCase()
    const v = part.slice(i + 1).trim()
    if (k === 'ts') ts = v
    else if (k === 'v1') v1 = v.toLowerCase()
  }
  if (!/^\d+$/.test(ts) || !v1) return false
  for (const id of new Set([dataId, dataId.toLowerCase()])) {
    const parts: string[] = []
    if (id) parts.push(`id:${id}`)
    if (xReq) parts.push(`request-id:${xReq}`)
    parts.push(`ts:${ts}`)
    if (safeEqual(await hmacHex(secret, parts.join(';') + ';'), v1)) return true
  }
  return false
}

async function log(requestId: string, topic: string, resourceId: string, result: string) {
  await admin.from('mp_webhook_events').insert({
    request_id: requestId.slice(0, 100),
    topic: topic.slice(0, 60),
    resource_id: resourceId.slice(0, 64),
    result,
  })
}

Deno.serve(async (req) => {
  if (req.method !== 'POST') return new Response('ok')

  const url = new URL(req.url)
  let body: { type?: string; data?: { id?: unknown } } = {}
  try {
    body = JSON.parse(await req.text())
  } catch {
    /* ignorar */
  }
  const dataId = (url.searchParams.get('data.id') ?? String(body?.data?.id ?? '')).trim()
  const topic = url.searchParams.get('type') ?? url.searchParams.get('topic') ?? String(body?.type ?? '')
  const requestId = req.headers.get('x-request-id') ?? ''

  if (!(await validSignature(req.headers.get('x-signature') ?? '', requestId, dataId))) {
    return new Response('invalid signature', { status: 401 })
  }
  if (!/^[A-Za-z0-9-]{1,64}$/.test(dataId)) {
    await log(requestId, topic, '', 'bad_id')
    return new Response('ok')
  }

  try {
    let preapprovalId = ''
    if (topic === 'subscription_preapproval') {
      preapprovalId = dataId
    } else if (topic === 'subscription_authorized_payment') {
      const r = await mpFetch(`/authorized_payments/${encodeURIComponent(dataId)}`)
      if (r.status === 404) {
        await log(requestId, topic, dataId, 'not_found')
        return new Response('ok')
      }
      if (!r.ok) throw new Error(`authorized_payments ${r.status}`)
      preapprovalId = String(((await r.json()) as { preapproval_id?: string }).preapproval_id ?? '')
    } else {
      await log(requestId, topic, dataId, 'ignored_topic')
      return new Response('ok')
    }
    if (!preapprovalId) {
      await log(requestId, topic, dataId, 'no_preapproval')
      return new Response('ok')
    }

    // Nunca confiar en el body: se vuelve a leer de la API de MP
    const r = await mpFetch(`/preapproval/${encodeURIComponent(preapprovalId)}`)
    if (r.status === 404) {
      await log(requestId, topic, preapprovalId, 'not_found')
      return new Response('ok')
    }
    if (!r.ok) throw new Error(`preapproval ${r.status}`)
    const result = await applyPreapproval(admin, (await r.json()) as MpPreapproval)
    await log(requestId, topic, preapprovalId, result)
    return new Response('ok')
  } catch (e) {
    console.warn('[mp-webhook]', e instanceof Error ? e.message : 'error')
    await log(requestId, topic, dataId, 'error')
    return new Response('retry', { status: 500 }) // MP reintenta
  }
})
