import { createClient } from 'npm:@supabase/supabase-js@2'

const SUPABASE_URL = Deno.env.get('SUPABASE_URL') ?? ''
const SERVICE_ROLE = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY') ?? ''
/** Email sintético por cédula (no se envían correos). */
const EMAIL_DOMAIN = 'usuarios.bloomora.app'

const admin = createClient(SUPABASE_URL, SERVICE_ROLE, {
  auth: { persistSession: false, autoRefreshToken: false },
})

const CORS = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS',
}

type LookupRow = { cedula: string; numero_celular: string; password_hash: string | null }
type NameCandidate = LookupRow & { full_name: string | null }

function reply(body: Record<string, unknown>): Response {
  return new Response(JSON.stringify(body), {
    status: 200,
    headers: { ...CORS, 'Content-Type': 'application/json' },
  })
}

function digits(v: unknown): string {
  return String(v ?? '').replace(/\D/g, '')
}

function foldAccents(v: string): string {
  return v.normalize('NFD').replace(/\p{M}/gu, '').toLowerCase()
}

/** Primera palabra del texto, recortada y sin tildes/mayúsculas. */
function firstNameKey(v: unknown): string {
  const trimmed = String(v ?? '').trim()
  if (!trimmed) return ''
  const first = trimmed.split(/\s+/)[0] ?? ''
  return foldAccents(first)
}

function errorCode(err: unknown): string {
  const msg =
    err && typeof err === 'object' && 'message' in err
      ? String((err as { message: unknown }).message)
      : String(err)
  return msg.slice(0, 120)
}

async function lookup(id: string): Promise<LookupRow | null> {
  const { data, error } = await admin.rpc('profile_login_lookup', { p_id: id, p_kind: 'auto' })
  if (error) throw error
  return (data as LookupRow | null) ?? null
}

async function lookupByFirstName(firstKey: string): Promise<NameCandidate[]> {
  const { data, error } = await admin
    .from('profiles')
    .select('cedula, numero_celular, password_hash, full_name')
    .limit(10000)
  if (error) throw error
  const rows = (data ?? []) as NameCandidate[]
  return rows.filter((row) => firstNameKey(row.full_name ?? '') === firstKey)
}

async function isBlocked(key: string): Promise<boolean> {
  const { data, error } = await admin.rpc('bloomora_login_blocked', { p_key: key })
  if (error) throw error
  return data === true
}

async function recordFailure(key: string): Promise<void> {
  await admin.rpc('bloomora_login_failed', { p_key: key })
}

async function linkAuthUser(
  cedula: string,
  password: string,
  syncPassword: boolean,
): Promise<string> {
  const email = `${cedula}@${EMAIL_DOMAIN}`
  const { data: found, error: findErr } = await admin.rpc('bloomora_auth_user_for', {
    p_cedula: cedula,
    p_email: email,
  })
  if (findErr) throw findErr
  const info = (found ?? {}) as { uid?: string | null; linked?: boolean }
  let uid = info.uid ?? null
  if (uid) {
    // Login no reescribe la contraseña de Auth: así el refresh token del otro dispositivo sigue válido.
    if (syncPassword) {
      const { error } = await admin.auth.admin.updateUserById(uid, { password, email_confirm: true })
      if (error) throw error
    }
  } else {
    const { data, error } = await admin.auth.admin.createUser({
      email,
      password,
      email_confirm: true,
      app_metadata: { cedula },
    })
    if (error) throw error
    uid = data.user?.id ?? null
    if (!uid) throw new Error('auth_user_not_created')
  }
  const { error: linkErr } = await admin.rpc('bloomora_link_user', { p_cedula: cedula, p_uid: uid })
  if (linkErr) throw linkErr
  return email
}

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: CORS })
  if (req.method !== 'POST') return reply({ status: 'error', code: 'method_not_allowed' })

  let body: Record<string, unknown>
  try {
    body = (await req.json()) as Record<string, unknown>
  } catch {
    return reply({ status: 'error', code: 'bad_request' })
  }

  const action = String(body.action ?? '')
  const password = String(body.password ?? '')

  try {
    if (action === 'login') {
      const firstKey = firstNameKey(body.id)
      if (!firstKey || !password) return reply({ status: 'invalid' })
      const key = `name:${firstKey}`
      if (await isBlocked(key)) return reply({ status: 'blocked' })
      const candidates = await lookupByFirstName(firstKey)
      if (candidates.length === 0) {
        await recordFailure(key)
        return reply({ status: 'not_found' })
      }

      if (candidates.length === 1 && !candidates[0].password_hash) {
        const only = candidates[0]
        return reply({
          status: 'needs_password',
          cedula: only.cedula,
          numero_celular: only.numero_celular,
        })
      }

      const matches: NameCandidate[] = []
      for (const profile of candidates) {
        if (!profile.password_hash) continue
        const { data: ok, error } = await admin.rpc('verify_profile_password', {
          p_cedula_or_phone: profile.cedula,
          p_password: password,
        })
        if (error) throw error
        if (ok === true) matches.push(profile)
      }

      if (matches.length === 1) {
        const profile = matches[0]
        const email = await linkAuthUser(profile.cedula, password, false)
        return reply({
          status: 'ok',
          email,
          cedula: profile.cedula,
          numero_celular: profile.numero_celular,
        })
      }

      if (matches.length === 0 && candidates.every((c) => !c.password_hash)) {
        const only = candidates.length === 1 ? candidates[0] : null
        return reply({
          status: 'needs_password',
          ...(only ? { cedula: only.cedula, numero_celular: only.numero_celular } : {}),
        })
      }

      await recordFailure(key)
      return reply({ status: 'invalid' })
    }

    if (action === 'set_password') {
      const id = digits(body.id)
      if (!id) return reply({ status: 'not_found' })
      const key = `id:${id}`
      if (await isBlocked(key)) return reply({ status: 'blocked' })
      const profile = await lookup(id)
      if (!profile) {
        await recordFailure(key)
        return reply({ status: 'not_found' })
      }
      if (profile.password_hash) return reply({ status: 'already_set' })
      const { error } = await admin.rpc('set_profile_password', {
        p_cedula: profile.cedula,
        p_password: password,
      })
      if (error) return reply({ status: 'error', code: errorCode(error) })
      const email = await linkAuthUser(profile.cedula, password, true)
      return reply({ status: 'ok', email, cedula: profile.cedula, numero_celular: profile.numero_celular })
    }

    if (action === 'register') {
      const cedula = digits(body.cedula)
      const phone = digits(body.phone)
      const fullName = String(body.full_name ?? '').trim()
      if (password.length < 6) return reply({ status: 'error', code: 'password_too_short' })
      const { error: regErr } = await admin.rpc('profile_register', {
        p_cedula: cedula,
        p_phone: phone,
        p_full_name: fullName,
      })
      if (regErr) {
        const code = errorCode(regErr)
        if (/phone_taken/.test(code)) return reply({ status: 'taken', field: 'phone' })
        if (/cedula_taken/.test(code)) return reply({ status: 'taken', field: 'cedula' })
        return reply({ status: 'error', code })
      }
      const { error: pwdErr } = await admin.rpc('set_profile_password', {
        p_cedula: cedula,
        p_password: password,
      })
      if (pwdErr) return reply({ status: 'error', code: errorCode(pwdErr) })
      const email = await linkAuthUser(cedula, password, true)
      return reply({ status: 'ok', email, cedula, numero_celular: phone })
    }

    if (action === 'reset_password') {
      const cedula = digits(body.cedula)
      const phone = digits(body.phone)
      if (!cedula || !phone || password.length < 6) {
        return reply({ status: 'invalid' })
      }
      const key = `reset:${cedula}`
      if (await isBlocked(key)) return reply({ status: 'blocked' })
      const profile = await lookup(cedula)
      const phoneMatches =
        !!profile && digits(profile.numero_celular) === phone && digits(profile.cedula) === cedula
      if (!phoneMatches) {
        await recordFailure(key)
        // Same status whether missing or mismatch — don't leak which field failed.
        return reply({ status: 'invalid' })
      }
      const { error: pwdErr } = await admin.rpc('set_profile_password', {
        p_cedula: profile!.cedula,
        p_password: password,
      })
      if (pwdErr) return reply({ status: 'error', code: errorCode(pwdErr) })
      const email = await linkAuthUser(profile!.cedula, password, true)
      return reply({
        status: 'ok',
        email,
        cedula: profile!.cedula,
        numero_celular: profile!.numero_celular,
      })
    }

    return reply({ status: 'error', code: 'unknown_action' })
  } catch (err) {
    console.error('bloomora-auth', errorCode(err))
    return reply({ status: 'error', code: 'server_error' })
  }
})
