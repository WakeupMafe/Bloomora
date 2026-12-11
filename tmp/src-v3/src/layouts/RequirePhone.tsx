import { useEffect, useState, type ReactNode } from 'react'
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
    void sb.auth.getSession().then(({ data }) => {
      if (active) setAuthState(data.session ? 'in' : 'out')
    })
    const { data: sub } = sb.auth.onAuthStateChange((_event, session) => {
      if (active) setAuthState(session ? 'in' : 'out')
    })
    return () => {
      active = false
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
