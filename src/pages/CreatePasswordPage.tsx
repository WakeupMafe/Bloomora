import { useEffect, useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { useQueryClient } from '@tanstack/react-query'
import { AuthErrorBanner } from '@/components/auth/AuthErrorBanner'
import { BunnyPassword } from '@/components/auth/BunnyPassword'
import { PasswordConfirmField } from '@/components/auth/PasswordConfirmField'
import { RegisterShell } from '@/components/auth/RegisterShell'
import { useBloomoraAlert } from '@/contexts/BloomoraAlertContext'
import { useBloomoraToast } from '@/contexts/BloomoraToastContext'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import { presentAuthError } from '@/lib/authErrorUi'
import {
  PROFILE_PASSWORD_MIN_LENGTH,
  type FormattedAuthError,
  type ProfileRow,
} from '@/services/supabase/profilesRepo'
import { authErrorFromResult, createFirstPassword } from '@/services/supabase/bloomoraAuth'
import { getSupabaseBrowserClient } from '@/services/supabase/client'
import '@/styles/auth-flow.css'

export function CreatePasswordPage() {
  const navigate = useNavigate()
  const qc = useQueryClient()
  const { showToast } = useBloomoraToast()
  const { alert } = useBloomoraAlert()
  const { phone, cedula, sessionReady, logoutPhone } = useUserPhone()
  const [password, setPassword] = useState('')
  const [passwordConfirm, setPasswordConfirm] = useState('')
  const [error, setError] = useState<FormattedAuthError | null>(null)
  const [loading, setLoading] = useState(false)

  useEffect(() => {
    if (sessionReady && (!phone || !cedula)) navigate('/entrar', { replace: true })
  }, [sessionReady, phone, cedula, navigate])

  const setUserError = (message: string) =>
    setError({ message, isSystem: false, fullText: message })

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)
    if (!phone || !cedula) {
      setUserError('No pudimos identificar tu perfil. Vuelve a entrar con tu número de teléfono.')
      return
    }
    if (password.length < PROFILE_PASSWORD_MIN_LENGTH) {
      setUserError(`La contraseña debe tener al menos ${PROFILE_PASSWORD_MIN_LENGTH} caracteres.`)
      return
    }
    if (password !== passwordConfirm) {
      setUserError('Las contraseñas no coinciden. Revísalas e inténtalo de nuevo.')
      return
    }
    const sb = getSupabaseBrowserClient()
    if (!sb) {
      presentAuthError(
        new Error(
          'Falta configurar Supabase (VITE_SUPABASE_URL y VITE_SUPABASE_ANON_KEY).',
        ),
        { setError, showToast, alert },
      )
      return
    }
    setLoading(true)
    try {
      const result = await createFirstPassword(sb, phone, password)
      if (result.status === 'already_set') {
        presentAuthError(authErrorFromResult(result), { setError, showToast, alert })
        logoutPhone()
        navigate('/entrar', { replace: true })
        return
      }
      if (result.status !== 'ok') {
        presentAuthError(authErrorFromResult(result), { setError, showToast, alert })
        return
      }
      qc.setQueryData(['profile', phone], (prev: ProfileRow | undefined) =>
        prev ? { ...prev, password_hash: 'set' } : prev,
      )
      showToast('¡Contraseña creada!')
      navigate('/app', { replace: true })
    } catch (err) {
      presentAuthError(err, { setError, showToast, alert })
    } finally {
      setLoading(false)
    }
  }

  if (!sessionReady || !phone || !cedula) return null

  return (
    <RegisterShell
      footer={
        <>
          <button
            type="submit"
            form="crear-contrasena-form"
            className="auth-flow__btn auth-flow__btn--pri"
            disabled={loading}
          >
            {loading ? 'Guardando…' : 'Guardar y entrar'}
          </button>
          <button
            type="button"
            className="auth-flow__btn auth-flow__btn--ghost"
            onClick={() => {
              logoutPhone()
              navigate('/entrar', { replace: true })
            }}
          >
            Salir
          </button>
        </>
      }
    >
      <form id="crear-contrasena-form" onSubmit={handleSubmit} className="flex flex-1 flex-col pb-2">
        <h1 className="auth-flow__title">Crea tu contraseña</h1>
        <p className="auth-flow__sub">
          Estamos realizando una limpieza de posibles fugas de datos en nuestro sistema.
          Por favor crea tu contraseña, porque detectamos que aún no tienes una.
        </p>
        <div className="mt-2">
          <BunnyPassword
            value={password}
            onChange={setPassword}
            id="crear-password"
            label={`Nueva contraseña (mín. ${PROFILE_PASSWORD_MIN_LENGTH})`}
            autoComplete="new-password"
          />
        </div>
        <PasswordConfirmField
          id="crear-password-confirm"
          value={passwordConfirm}
          onChange={setPasswordConfirm}
        />
        <div className="mt-3">
          <AuthErrorBanner error={error} />
        </div>
      </form>
    </RegisterShell>
  )
}
