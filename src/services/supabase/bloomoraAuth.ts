import type { SupabaseClient } from '@supabase/supabase-js'

export type BloomoraAuthResult =
  | { status: 'ok'; email: string; cedula: string; numero_celular: string }
  | {
      status: 'needs_password'
      cedula?: string
      numero_celular?: string
    }
  | { status: 'not_found' | 'invalid' | 'already_set' | 'blocked' }
  | { status: 'taken'; field: 'cedula' | 'phone' }
  | { status: 'error'; code: string }

async function callAuth(
  sb: SupabaseClient,
  body: Record<string, unknown>,
): Promise<BloomoraAuthResult> {
  const { data, error } = await sb.functions.invoke('bloomora-auth', { body })
  if (error) throw error
  if (!data || typeof data !== 'object' || !('status' in data)) {
    throw new Error('Respuesta inválida del servidor de acceso')
  }
  return data as BloomoraAuthResult
}

async function signInIfOk(
  sb: SupabaseClient,
  result: BloomoraAuthResult,
  password: string,
): Promise<BloomoraAuthResult> {
  if (result.status !== 'ok') return result
  const { error } = await sb.auth.signInWithPassword({ email: result.email, password })
  if (error) throw error
  return result
}

/** Solo dígitos; si viene +57 / 57 con 12 dígitos, quita el prefijo. */
function phoneId(id: string): string {
  const d = id.replace(/\D/g, '')
  if (d.length === 12 && d.startsWith('57')) return d.slice(2)
  return d
}

export async function loginWithPassword(
  sb: SupabaseClient,
  id: string,
  password: string,
): Promise<BloomoraAuthResult> {
  return signInIfOk(
    sb,
    await callAuth(sb, { action: 'login', id: phoneId(id), password }),
    password,
  )
}

export async function createFirstPassword(
  sb: SupabaseClient,
  id: string,
  password: string,
): Promise<BloomoraAuthResult> {
  return signInIfOk(
    sb,
    await callAuth(sb, { action: 'set_password', id: phoneId(id), password }),
    password,
  )
}

export async function resetPasswordWithIdentity(
  sb: SupabaseClient,
  input: { cedula: string; phone: string; password: string },
): Promise<BloomoraAuthResult> {
  const result = await callAuth(sb, {
    action: 'reset_password',
    cedula: input.cedula,
    phone: phoneId(input.phone),
    password: input.password,
  })
  return signInIfOk(sb, result, input.password)
}

export async function registerAccount(
  sb: SupabaseClient,
  input: { cedula: string; phone: string; fullName: string; password: string },
): Promise<BloomoraAuthResult> {
  const result = await callAuth(sb, {
    action: 'register',
    cedula: input.cedula,
    phone: phoneId(input.phone),
    full_name: input.fullName,
    password: input.password,
  })
  return signInIfOk(sb, result, input.password)
}

export function authErrorFromResult(
  result: BloomoraAuthResult,
  context: 'login' | 'recover' = 'login',
): Error {
  switch (result.status) {
    case 'not_found':
      return new Error(
        context === 'recover'
          ? 'No hay perfil con ese dato. Revisa cédula o celular, o crea tu cuenta en Registrarme.'
          : 'No hay perfil con ese número de teléfono. Revisa el número, o crea tu cuenta en Crear cuenta.',
      )
    case 'invalid':
      return new Error(
        context === 'recover'
          ? 'No pudimos verificar tus datos. Revisa cédula y celular e inténtalo de nuevo.'
          : 'Número de teléfono o contraseña incorrectos. Inténtalo de nuevo.',
      )
    case 'blocked':
      return new Error('Demasiados intentos. Espera 15 minutos e inténtalo de nuevo.')
    case 'already_set':
      return new Error(
        'Esta cuenta ya tiene contraseña. Entra con tu número de teléfono y tu contraseña.',
      )
    case 'taken':
      return new Error(
        result.field === 'phone'
          ? 'Ese celular ya está registrado. Entra desde Ingresar.'
          : 'Esa cédula ya está registrada. Entra desde Ingresar.',
      )
    case 'error':
      return new Error(result.code)
    default:
      return new Error('No se pudo entrar. Inténtalo de nuevo.')
  }
}
