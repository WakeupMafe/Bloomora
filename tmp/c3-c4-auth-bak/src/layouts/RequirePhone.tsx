import { useEffect, useState, type ReactNode } from 'react'
import { isAuthRetryableFetchError } from '@supabase/supabase-js'
import { useNavigate } from 'react-router-dom'
import { useBloomoraToast } from '@/contexts/BloomoraToastContext'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import { useBloomoraProfile } from '@/hooks/useBloomoraProfile'
import { getSupabaseBrowserClient } from '@/services/supabase/client'

type AuthState = 'loading' | 'in' | 'out'

/**
 * Exige sesión de Supabase Auth además de cédula/celular guardados.
 * Sesión vieja sin JWT → cierra y manda a /entrar. Sin contraseña → /crear-contrasena.
 */
export function RequirePhone({ children }: { children: ReactNode }) {
  const { phone, cedula, sessionReady, logoutPhone } = useUserPhone()
  const { showToast } = useBloomoraToast()
  const navigate = useNavigate()
  const [authState, setAuthState] = useState<AuthState>('loading')

  useEffect(() => {
    const sb = getSupabaseBrowserClient()
    if (!sb) {
      setAuthState('out')
      return
    }
    let active = true
    let retryId: number | undefined
    const check = async () => {
      window.clearTimeout(retryId)
      const { data, error } = await sb.auth.getSession()
      if (!active) return
      if (data.session) {
        setAuthState('in')
        return
      }
      if (error && (isAuthRetryableFetchError(error) || !navigator.onLine)) {
        // Falla de red al renovar el token: NO es cierre de sesión. Se conserva y se reintenta.
        setAuthState((prev) => (prev === 'loading' ? 'in' : prev))
        retryId = window.setTimeout(() => void check(), 15000)
        return
      }
      setAuthState('out')
    }
    void check()
    const onWake = () => {
      if (document.visibilityState !== 'visible') return
      void sb.auth.startAutoRefresh()
      void check()
    }
    const onOnline = () => {
      void check()
    }
    document.addEventListener('visibilitychange', onWake)
    window.addEventListener('online', onOnline)
    const { data: sub } = sb.auth.onAuthStateChange((event, session) => {
      if (!active) return
      if (session) setAuthState('in')
      else if (event === 'SIGNED_OUT') setAuthState('out')
    })
    return () => {
      active = false
      window.clearTimeout(retryId)
      document.removeEventListener('visibilitychange', onWake)
      window.removeEventListener('online', onOnline)
      sub.subscription.unsubscribe()
    }
  }, [])

  const hasSession = sessionReady && !!phone && !!cedula && authState === 'in'
  const profileQuery = useBloomoraProfile(hasSession ? phone : null)
  const needsPassword = !!profileQuery.data && !profileQuery.data.password_hash

  useEffect(() => {
    if (!sessionReady || authState === 'loading') return
    if (!phone || !cedula) {
      navigate('/entrar', { replace: true })
      return
    }
    if (authState === 'out') {
      logoutPhone()
      showToast('Por seguridad, vuelve a entrar con tu cédula o celular y tu contraseña.')
      navigate('/entrar', { replace: true })
      return
    }
    if (needsPassword) navigate('/crear-contrasena', { replace: true })
  }, [phone, cedula, sessionReady, authState, needsPassword, logoutPhone, showToast, navigate])

  if (!hasSession) return null
  if (profileQuery.isPending || needsPassword) return null
  return <>{children}</>
}
