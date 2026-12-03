import { useEffect, type ReactNode } from 'react'
import { useNavigate } from 'react-router-dom'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import { useBloomoraProfile } from '@/hooks/useBloomoraProfile'

/**
 * Redirige a /entrar si no hay sesión, y a /crear-contrasena si el perfil
 * aún no tiene contraseña (incluye sesiones viejas guardadas en localStorage).
 */
export function RequirePhone({ children }: { children: ReactNode }) {
  const { phone, cedula, sessionReady } = useUserPhone()
  const navigate = useNavigate()
  const hasSession = sessionReady && !!phone && !!cedula
  const profileQuery = useBloomoraProfile(hasSession ? phone : null)
  const needsPassword = !!profileQuery.data && !profileQuery.data.password_hash

  useEffect(() => {
    if (!sessionReady) return
    if (!phone || !cedula) {
      navigate('/entrar', { replace: true })
      return
    }
    if (needsPassword) navigate('/crear-contrasena', { replace: true })
  }, [phone, cedula, sessionReady, needsPassword, navigate])

  if (!hasSession) return null
  if (profileQuery.isPending || needsPassword) return null
  return <>{children}</>
}
