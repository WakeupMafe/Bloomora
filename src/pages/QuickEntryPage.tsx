import { useEffect, useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { AuthErrorBanner } from '@/components/auth/AuthErrorBanner'
import { BunnyPassword } from '@/components/auth/BunnyPassword'
import { PasswordConfirmField } from '@/components/auth/PasswordConfirmField'
import { RegisterShell } from '@/components/auth/RegisterShell'
import { BloomyPose } from '@/components/brand/BloomyPose'
import { useBloomoraAlert } from '@/contexts/BloomoraAlertContext'
import { useBloomoraToast } from '@/contexts/BloomoraToastContext'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import { presentAuthError } from '@/lib/authErrorUi'
import { isValidCedula } from '@/lib/cedula'
import { isValidPhone, normalizePhone } from '@/lib/userPhone'
import {
  PROFILE_PASSWORD_MIN_LENGTH,
  type FormattedAuthError,
} from '@/services/supabase/profilesRepo'
import {
  authErrorFromResult,
  createFirstPassword,
  loginWithPassword,
  resetPasswordWithIdentity,
} from '@/services/supabase/bloomoraAuth'
import { getSupabaseBrowserClient } from '@/services/supabase/client'
import '@/styles/auth-flow.css'

type Mode = 'login' | 'createPassword' | 'recover'

/** Solo dígitos; si viene +57 / 57 con 12 dígitos, quita el prefijo. */
function loginPhoneDigits(raw: string): string {
  const d = normalizePhone(raw)
  if (d.length === 12 && d.startsWith('57')) return d.slice(2)
  return d
}

export function QuickEntryPage() {
  const navigate = useNavigate()
  const { showToast } = useBloomoraToast()
  const { alert } = useBloomoraAlert()
  const { setSession, phone } = useUserPhone()
  const [raw, setRaw] = useState('')
  const [cedulaRaw, setCedulaRaw] = useState('')
  const [phoneRaw, setPhoneRaw] = useState('')
  const [password, setPassword] = useState('')
  const [passwordConfirm, setPasswordConfirm] = useState('')
  const [mode, setMode] = useState<Mode>('login')
  const [error, setError] = useState<FormattedAuthError | null>(null)
  const [loading, setLoading] = useState(false)
  const [idFocused, setIdFocused] = useState(false)
  const [cedulaFocused, setCedulaFocused] = useState(false)
  const [phoneFocused, setPhoneFocused] = useState(false)

  const phoneLoginDigits = loginPhoneDigits(raw)
  const cedulaDigits = normalizePhone(cedulaRaw)
  const phoneDigits = normalizePhone(phoneRaw)
  const isCreate = mode === 'createPassword'
  const isRecover = mode === 'recover'

  useEffect(() => {
    if (phone) navigate('/app', { replace: true })
  }, [phone, navigate])

  const setUserError = (message: string) => {
    setError({ message, isSystem: false, fullText: message })
  }

  const resetToLogin = () => {
    setMode('login')
    setPassword('')
    setPasswordConfirm('')
    setCedulaRaw('')
    setPhoneRaw('')
    setError(null)
  }

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)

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

    if (mode === 'recover') {
      if (!isValidCedula(cedulaDigits)) {
        setUserError('Escribe tu cédula (6 a 12 dígitos), solo números.')
        return
      }
      if (!isValidPhone(phoneDigits)) {
        setUserError('Escribe tu celular (10 a 15 dígitos), solo números.')
        return
      }
      if (password.length < PROFILE_PASSWORD_MIN_LENGTH) {
        setUserError(
          `La contraseña debe tener al menos ${PROFILE_PASSWORD_MIN_LENGTH} caracteres.`,
        )
        return
      }
      if (password !== passwordConfirm) {
        setUserError(
          'Las contraseñas no coinciden. Revísalas e inténtalo de nuevo.',
        )
        return
      }

      setLoading(true)
      try {
        const result = await resetPasswordWithIdentity(sb, {
          cedula: cedulaDigits,
          phone: phoneDigits,
          password,
        })
        if (result.status !== 'ok') {
          presentAuthError(authErrorFromResult(result, 'recover'), {
            setError,
            showToast,
            alert,
          })
          return
        }
        showToast('¡Contraseña actualizada! Bienvenida.')
        setSession(result.numero_celular, result.cedula)
        navigate('/app', { replace: true })
      } catch (err) {
        presentAuthError(err, { setError, showToast, alert })
      } finally {
        setLoading(false)
      }
      return
    }

    if (!phoneLoginDigits) {
      setUserError('Escribe tu número de teléfono.')
      return
    }
    if (!isValidPhone(phoneLoginDigits)) {
      setUserError('Escribe tu número de teléfono (10 a 15 dígitos), solo números.')
      return
    }

    if (mode === 'createPassword') {
      if (password.length < PROFILE_PASSWORD_MIN_LENGTH) {
        setUserError(
          `La contraseña debe tener al menos ${PROFILE_PASSWORD_MIN_LENGTH} caracteres.`,
        )
        return
      }
      if (password !== passwordConfirm) {
        setUserError(
          'Las contraseñas no coinciden. Revísalas e inténtalo de nuevo.',
        )
        return
      }
    } else if (!password) {
      setUserError('Escribe tu contraseña.')
      return
    }

    setLoading(true)
    try {
      if (mode === 'createPassword') {
        const created = await createFirstPassword(sb, phoneLoginDigits, password)
        if (created.status !== 'ok') {
          presentAuthError(authErrorFromResult(created), { setError, showToast, alert })
          return
        }
        showToast('¡Contraseña creada! Bienvenida.')
        setSession(created.numero_celular, created.cedula)
        navigate('/app', { replace: true })
        return
      }

      const result = await loginWithPassword(sb, phoneLoginDigits, password)
      if (result.status === 'needs_password') {
        setMode('createPassword')
        setPassword('')
        setPasswordConfirm('')
        setError(null)
        showToast('Crea tu contraseña para continuar.')
        return
      }
      if (result.status !== 'ok') {
        presentAuthError(authErrorFromResult(result), { setError, showToast, alert })
        return
      }
      showToast('¡Bienvenida!')
      setSession(result.numero_celular, result.cedula)
      navigate('/app', { replace: true })
    } catch (err) {
      presentAuthError(err, { setError, showToast, alert })
    } finally {
      setLoading(false)
    }
  }

  if (phone) return null

  const primaryLabel = loading
    ? isRecover
      ? 'Guardando…'
      : isCreate
        ? 'Guardando…'
        : 'Entrando…'
    : isRecover
      ? 'Guardar y entrar'
      : isCreate
        ? 'Guardar y entrar'
        : 'Entrar'

  return (
    <RegisterShell
      backTo="/"
      footer={
        <>
          <button
            type="submit"
            form="entrar-form"
            className="auth-flow__btn auth-flow__btn--pri"
            disabled={loading}
          >
            {primaryLabel}
          </button>
          {isCreate || isRecover ? (
            <button
              type="button"
              className="auth-flow__btn auth-flow__btn--ghost"
              onClick={resetToLogin}
            >
              Volver
            </button>
          ) : (
            <Link to="/phone" className="auth-flow__btn auth-flow__btn--ghost">
              ¿Primera vez aquí? <b>Crear cuenta</b>
            </Link>
          )}
        </>
      }
    >
      <form
        id="entrar-form"
        onSubmit={handleSubmit}
        className="flex flex-1 flex-col pb-2"
      >
        {isRecover ? (
          <>
            <BloomyPose pose="think" sizePx={140} priority />
            <h1 className="auth-flow__title">Recuperar contraseña</h1>
            <p className="auth-flow__sub">
              Confirma tu cédula y celular registrados para crear una nueva
              contraseña.
            </p>

            <label className="auth-flow__label" htmlFor="recover-cedula">
              Cédula
            </label>
            <div
              className={`auth-flow__field ${cedulaFocused ? 'auth-flow__field--focus' : ''}`}
            >
              <input
                id="recover-cedula"
                type="text"
                inputMode="numeric"
                autoComplete="username"
                value={cedulaRaw}
                onFocus={() => setCedulaFocused(true)}
                onBlur={() => setCedulaFocused(false)}
                onChange={(e) => setCedulaRaw(e.target.value)}
                placeholder="1234567890"
              />
            </div>

            <label className="auth-flow__label mt-3" htmlFor="recover-phone">
              Celular
            </label>
            <div
              className={`auth-flow__field ${phoneFocused ? 'auth-flow__field--focus' : ''}`}
            >
              <input
                id="recover-phone"
                type="text"
                inputMode="numeric"
                autoComplete="tel"
                value={phoneRaw}
                onFocus={() => setPhoneFocused(true)}
                onBlur={() => setPhoneFocused(false)}
                onChange={(e) => setPhoneRaw(e.target.value)}
                placeholder="300 123 4567"
              />
            </div>

            <div className="mt-2">
              <BunnyPassword
                value={password}
                onChange={setPassword}
                id="recover-password"
                label={`Nueva contraseña (mín. ${PROFILE_PASSWORD_MIN_LENGTH})`}
                autoComplete="new-password"
                bunnySizePx={160}
                showBunny
              />
            </div>
            <PasswordConfirmField
              id="recover-password-confirm"
              value={passwordConfirm}
              onChange={setPasswordConfirm}
            />
          </>
        ) : !isCreate ? (
          <>
            <BloomyPose pose="wave" sizePx={140} priority />
            <h1 className="auth-flow__title">¡Qué bueno verte!</h1>
            <p className="auth-flow__sub">Entra con tu número de teléfono.</p>

            <label className="auth-flow__label" htmlFor="entrar-id">
              Número de teléfono
            </label>
            <div
              className={`auth-flow__field ${idFocused ? 'auth-flow__field--focus' : ''}`}
            >
              <input
                id="entrar-id"
                type="tel"
                inputMode="numeric"
                autoComplete="tel"
                value={raw}
                onFocus={() => setIdFocused(true)}
                onBlur={() => setIdFocused(false)}
                onChange={(e) => setRaw(e.target.value)}
                placeholder="300 123 4567"
              />
            </div>

            <div className="mt-2">
              <BunnyPassword
                value={password}
                onChange={setPassword}
                id="entrar-password"
                label="Contraseña"
                autoComplete="current-password"
                bunnySizePx={140}
                showBunny={false}
              />
            </div>

            <p className="mt-4 text-right text-base font-bold text-bloomora-deep">
              <button
                type="button"
                className="underline decoration-2 underline-offset-4"
                onClick={() => {
                  setMode('recover')
                  setPassword('')
                  setPasswordConfirm('')
                  setError(null)
                }}
              >
                ¿La olvidaste?
              </button>
            </p>
          </>
        ) : (
          <>
            <h1 className="auth-flow__title">Crear contraseña</h1>
            <p className="auth-flow__sub">
              Estamos realizando una limpieza de posibles fugas de datos en nuestro
              sistema. Por favor crea tu contraseña, porque detectamos que aún no
              tienes una (mín. {PROFILE_PASSWORD_MIN_LENGTH} caracteres).
            </p>

            <label className="auth-flow__label" htmlFor="entrar-id">
              Número de teléfono
            </label>
            <div
              className={`auth-flow__field ${idFocused ? 'auth-flow__field--focus' : ''}`}
            >
              <input
                id="entrar-id"
                type="tel"
                inputMode="numeric"
                autoComplete="tel"
                value={raw}
                readOnly
                onFocus={() => setIdFocused(true)}
                onBlur={() => setIdFocused(false)}
                onChange={(e) => {
                  setRaw(e.target.value)
                  setMode('login')
                  setPasswordConfirm('')
                }}
                placeholder="300 123 4567"
              />
            </div>

            <div className="mt-2">
              <BunnyPassword
                value={password}
                onChange={setPassword}
                id="entrar-password"
                label={`Nueva contraseña (mín. ${PROFILE_PASSWORD_MIN_LENGTH})`}
                autoComplete="new-password"
                bunnySizePx={160}
                showBunny
              />
            </div>
            <PasswordConfirmField
              id="entrar-password-confirm"
              value={passwordConfirm}
              onChange={setPasswordConfirm}
            />
          </>
        )}

        <div className="mt-3">
          <AuthErrorBanner error={error} />
        </div>
      </form>
    </RegisterShell>
  )
}
