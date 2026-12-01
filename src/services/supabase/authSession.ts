import type { SupabaseClient } from '@supabase/supabase-js'

const AUTH_TABLES = new Set(['agenda_tasks', 'categories'])

let anonymousSignIn: Promise<void> | null = null

/** Sesión anónima persistida. El id sale de getUser(), que es lo que RLS compara con auth.uid(). */
export async function ensureAuthUserId(sb: SupabaseClient): Promise<string> {
  const { data: sessionData, error: sessionError } = await sb.auth.getSession()
  if (sessionError) throw sessionError
  if (!sessionData.session) {
    if (!anonymousSignIn) {
      anonymousSignIn = sb.auth
        .signInAnonymously()
        .then(({ error }) => {
          if (error) throw error
        })
        .finally(() => {
          anonymousSignIn = null
        })
    }
    await anonymousSignIn
  }
  const { data, error } = await sb.auth.getUser()
  if (error) throw error
  const id = data.user?.id
  if (!id) throw new Error('No hay usuario de Supabase Auth')
  return id
}

function withUserId(values: unknown, userId: string): unknown {
  if (Array.isArray(values)) return values.map((row) => withUserId(row, userId))
  if (values && typeof values === 'object') {
    return { ...(values as Record<string, unknown>), user_id: userId }
  }
  return values
}

function isThenable(value: unknown): value is PromiseLike<unknown> {
  return (
    !!value &&
    (typeof value === 'object' || typeof value === 'function') &&
    typeof (value as { then?: unknown }).then === 'function'
  )
}

/** Encadena .select()/.single() aunque el insert espere primero a getUser(). */
function deferBuilder(pending: Promise<unknown>): unknown {
  return new Proxy(function deferredQuery() {}, {
    get(_target, prop) {
      if (prop === 'then') {
        return (
          onFulfilled?: (value: unknown) => unknown,
          onRejected?: (reason: unknown) => unknown,
        ) =>
          pending.then((builder) =>
            (builder as PromiseLike<unknown>).then(onFulfilled, onRejected),
          )
      }
      if (prop === 'catch') {
        return (onRejected?: (reason: unknown) => unknown) =>
          pending.then((builder) => (builder as Promise<unknown>).catch(onRejected))
      }
      if (prop === 'finally') {
        return (onFinally?: () => void) =>
          pending.then((builder) => (builder as Promise<unknown>).finally(onFinally))
      }
      return (...args: unknown[]) =>
        deferBuilder(
          pending.then((builder) => {
            const fn = (builder as Record<PropertyKey, unknown>)[prop]
            if (typeof fn !== 'function') {
              throw new Error(`No se puede llamar ${String(prop)} en la consulta`)
            }
            return (fn as (...a: unknown[]) => unknown).apply(builder, args)
          }),
        )
    },
  })
}

function guardQuery(sb: SupabaseClient, builder: unknown): unknown {
  return new Proxy(builder as object, {
    get(target, prop, receiver) {
      if (prop === 'then') {
        const then = (target as PromiseLike<unknown>).then.bind(target)
        return (
          onFulfilled?: (value: unknown) => unknown,
          onRejected?: (reason: unknown) => unknown,
        ) => ensureAuthUserId(sb).then(() => then(onFulfilled, onRejected))
      }
      const value = Reflect.get(target, prop, receiver)
      if (typeof value !== 'function') return value
      return (...args: unknown[]) => {
        if (prop === 'insert' || prop === 'upsert') {
          return deferBuilder(
            ensureAuthUserId(sb).then((userId) => {
              const next = [...args]
              next[0] = withUserId(next[0], userId)
              return (value as (...a: unknown[]) => unknown).apply(target, next)
            }),
          )
        }
        const result = (value as (...a: unknown[]) => unknown).apply(target, args)
        if (isThenable(result)) return guardQuery(sb, result)
        return result
      }
    },
  })
}

export function guardAuthTables(client: SupabaseClient): SupabaseClient {
  return new Proxy(client, {
    get(target, prop, receiver) {
      if (prop === 'from') {
        return (table: string) => {
          const builder = target.from(table)
          if (!AUTH_TABLES.has(table)) return builder
          return guardQuery(target, builder)
        }
      }
      const value = Reflect.get(target, prop, receiver)
      return typeof value === 'function'
        ? (value as (...args: unknown[]) => unknown).bind(target)
        : value
    },
  })
}
