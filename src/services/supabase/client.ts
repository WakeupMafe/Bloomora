import { createClient, type SupabaseClient } from '@supabase/supabase-js'
import { guardAuthTables } from '@/services/supabase/authSession'

let browserClient: SupabaseClient | null = null

/**
 * Lazy Supabase browser client.
 * Env: `VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY`
 *
 * Modo simple sigue identificando al usuario por celular/cédula en localStorage.
 * La sesión anónima se persiste para que RLS de agenda_tasks y categories
 * pueda leer auth.uid(). Esas dos tablas exigen sesión antes de consultar
 * e inyectan user_id en insert/upsert.
 */
export function getSupabaseBrowserClient(): SupabaseClient | null {
  const url = import.meta.env.VITE_SUPABASE_URL as string | undefined
  const key = import.meta.env.VITE_SUPABASE_ANON_KEY as string | undefined
  if (!url || !key) return null
  if (!browserClient) {
    browserClient = guardAuthTables(
      createClient(url, key, {
        auth: {
          persistSession: true,
          autoRefreshToken: true,
          detectSessionInUrl: false,
        },
      }),
    )
  }
  return browserClient
}
