import { useEffect, useId, useRef, useState } from 'react'
import { useNavigate } from 'react-router-dom'
import conejoAvatar from '@/assets/ConejoAvatar.png'
import conejoBoy from '@/assets/ConejoBoy.png'
import conejitaGirl from '@/assets/ConejitaGirl.png'
import conejoLofi from '@/assets/ConejoLofi.png'
import { BackButton } from '@/components/navigation/BackButton'
import { BloomoraImage } from '@/components/ui/BloomoraImage'
import { Button } from '@/components/ui/Button'
import { useBloomoraAlert } from '@/contexts/BloomoraAlertContext'
import { useBloomoraToast } from '@/contexts/BloomoraToastContext'
import { useUserPhone } from '@/contexts/UserPhoneContext'
import {
  useBloomoraProfile,
  useUpdateProfileMutation,
} from '@/hooks/useBloomoraProfile'
import { isValidCedula, normalizeCedula } from '@/lib/cedula'
import { isBloomoraNativeApp } from '@/lib/nativePlatform'
import { enableBloomoraPush } from '@/lib/push/bloomoraPush'
import {
  openExactAlarmSettings,
  scheduleNativeTestNotification,
} from '@/lib/push/nativeNotifications'
import {
  FONT_SCALE_OPTIONS,
  applyFontScale,
  readFontScale,
  type FontScaleId,
} from '@/lib/fontScale'
import { ThemeSelector } from '@/features/profile/ThemeSelector'
import {
  applyThemePreference,
  parseThemePreference,
  resolveEffectiveThemeId,
  serializeThemePreference,
  type ThemePreference,
} from '@/theme/bloomoraAppThemes'
import { cn } from '@/utils/cn'

type AvatarOptionId = 'bunny' | 'conejoBoy' | 'conejoLofi' | 'conejitaGirl'

const IMAGE_AVATAR_IDS: AvatarOptionId[] = [
  'bunny',
  'conejoBoy',
  'conejoLofi',
  'conejitaGirl',
]

const AVATAR_OPTIONS: {
  id: AvatarOptionId
  label: string
  image?: string
}[] = [
  { id: 'bunny', label: 'Conejita tulipán', image: conejoAvatar },
  { id: 'conejoBoy', label: 'Conejo boy', image: conejoBoy },
  { id: 'conejoLofi', label: 'Conejo lofi', image: conejoLofi },
  { id: 'conejitaGirl', label: 'Conejita girl', image: conejitaGirl },
]

function TrashIcon({ className }: { className?: string }) {
  return (
    <svg
      className={className}
      width="16"
      height="16"
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth="2"
      strokeLinecap="round"
      strokeLinejoin="round"
      aria-hidden
    >
      <path d="M3 6h18M8 6V4a1 1 0 0 1 1 -1h6a1 1 0 0 1 1 1 v2M19 6v14a2 2 0 01-2 2H7a2 2 0 01-2-2V6M10 11v6M14 11v6" />
    </svg>
  )
}

function avatarIdFromProfile(preset: string | null | undefined): AvatarOptionId {
  if (preset && IMAGE_AVATAR_IDS.includes(preset as AvatarOptionId))
    return preset as AvatarOptionId
  return 'bunny'
}

function NativeAlertsSection({ className }: { className?: string }) {
  const [status, setStatus] = useState<string | null>(null)
  if (!isBloomoraNativeApp()) return null

  const runTest = async () => {
    setStatus(null)
    const ok = await scheduleNativeTestNotification(5)
    setStatus(
      ok
        ? 'Listo: bloquea la pantalla, sonará en 5 segundos.'
        : 'Activa las notificaciones de Bloomora en Ajustes de Android.',
    )
  }

  return (
    <section
      className={cn(
        'rounded-2xl border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-2)] p-4',
        className,
      )}
    >
      <p className="text-sm font-bold text-bloomora-deep">
        Avisos nativos del celular
      </p>
      <div className="mt-3 flex flex-wrap gap-2">
        <button
          type="button"
          onClick={() => void runTest()}
          className="inline-flex min-h-10 items-center rounded-pill bg-bloomora-violet px-4 text-sm font-semibold text-white transition hover:opacity-90"
        >
          Probar aviso nativo (5s)
        </button>
        <button
          type="button"
          onClick={() => void openExactAlarmSettings()}
          className="inline-flex min-h-10 items-center rounded-pill border border-[color:var(--bloomora-border)] px-4 text-sm font-semibold text-bloomora-violet transition hover:bg-[color:var(--bloomora-surface-3)]"
        >
          Permitir alarmas exactas
        </button>
      </div>
      {status ? (
        <p className="mt-2 text-xs font-medium text-bloomora-violet">{status}</p>
      ) : null}
    </section>
  )
}

export function EditProfilePage() {
  const navigate = useNavigate()
  const { showToast } = useBloomoraToast()
  const { confirm } = useBloomoraAlert()
  const { phone, logoutPhone } = useUserPhone()
  const { data: profile, isLoading } = useBloomoraProfile(phone)
  const updateMut = useUpdateProfileMutation(phone)

  const nameId = useId()
  const cedulaId = useId()
  const emailId = useId()
  const [name, setName] = useState('')
  const [cedula, setCedula] = useState('')
  const [email, setEmail] = useState('')
  const [fontScale, setFontScale] = useState<FontScaleId>(() => readFontScale())
  const [themePref, setThemePref] = useState<ThemePreference>({
    kind: 'fixed',
    themeId: 'pink',
  })
  const [avatarId, setAvatarId] = useState<AvatarOptionId>('bunny')
  const [saveError, setSaveError] = useState<string | null>(null)
  const [themeSaving, setThemeSaving] = useState(false)
  /** Preferencia confirmada en perfil / última mutación exitosa (para restaurar al salir). */
  const savedThemeRef = useRef<ThemePreference>({
    kind: 'fixed',
    themeId: 'pink',
  })
  const themeSaveGen = useRef(0)

  useEffect(() => {
    if (!profile) return
    setName(profile.full_name?.trim() || 'Usuario')
    setCedula(profile.cedula ?? '')
    setEmail(profile.email ?? '')
    const saved = parseThemePreference(profile.preferred_theme)
    savedThemeRef.current = saved
    setThemePref(saved)
    setAvatarId(avatarIdFromProfile(profile.avatar_preset))
  }, [profile])

  useEffect(() => {
    return () => {
      // Si salió con un preview que no quedó guardado, restaura el del perfil.
      applyThemePreference(savedThemeRef.current)
    }
  }, [])

  const circleSrc =
    AVATAR_OPTIONS.find((opt) => opt.id === avatarId)?.image ?? conejoAvatar

  const handleThemePreference = (next: ThemePreference) => {
    setThemePref(next)
    applyThemePreference(next)
  }

  const handleSaveThemeOnly = async () => {
    if (!phone) return
    const raw = serializeThemePreference(themePref)
    if (raw === serializeThemePreference(savedThemeRef.current)) return
    const gen = ++themeSaveGen.current
    setThemeSaving(true)
    try {
      await updateMut.mutateAsync({ preferred_theme: raw })
      if (gen !== themeSaveGen.current) return
      savedThemeRef.current = themePref
      showToast('Tema guardado')
    } catch (err) {
      if (gen !== themeSaveGen.current) return
      applyThemePreference(savedThemeRef.current)
      setThemePref(savedThemeRef.current)
      showToast(
        err instanceof Error ? err.message : 'No se pudo guardar el tema.',
      )
    } finally {
      if (gen === themeSaveGen.current) setThemeSaving(false)
    }
  }

  const handleSave = async (e: React.FormEvent<HTMLFormElement>) => {
    e.preventDefault()
    setSaveError(null)
    if (!phone || !profile) return
    const cedulaDigits = normalizeCedula(cedula)
    if (!isValidCedula(cedulaDigits)) {
      setSaveError('Ingresa una cédula válida (6 a 12 dígitos).')
      return
    }
    const patch: Parameters<typeof updateMut.mutateAsync>[0] = {
      full_name: name.trim() || 'Usuario',
      cedula: cedulaDigits,
      email: email.trim() || null,
      avatar_preset: avatarId,
      preferred_theme: serializeThemePreference(themePref),
    }

    const previousPreset = avatarIdFromProfile(profile.avatar_preset)
    if (avatarId !== previousPreset) {
      // Solo al cambiar de preset se descarta una foto subida.
      patch.avatar_url = null
      patch.avatar_public_url = null
      patch.avatar_storage_path = null
    }

    try {
      await updateMut.mutateAsync(patch)
      savedThemeRef.current = themePref
      showToast('¡Cambios enviados!')
    } catch (err) {
      setSaveError(
        err instanceof Error ? err.message : 'No se pudo guardar el perfil.',
      )
    }
  }

  const handleCancel = () => {
    setSaveError(null)
    applyThemePreference(savedThemeRef.current)
    setThemePref(savedThemeRef.current)
    navigate('/app')
  }

  const handleDeleteAccount = async () => {
    const ok = await confirm({
      title: '¿Cerrar sesión en este dispositivo?',
      description: 'Tus datos siguen en Supabase.',
      confirmLabel: 'Cerrar sesión',
      tone: 'danger',
    })
    if (!ok) return
    logoutPhone()
    navigate('/entrar')
  }

  return (
    <div className="relative isolate min-h-dvh bg-bloomora-snow">
      <div
        className="bloomora-page-glows pointer-events-none absolute inset-0 -z-10"
        aria-hidden
      >
        <div className="absolute inset-0 bg-gradient-to-b from-bloomora-lavender-50/40 via-bloomora-snow to-bloomora-mist/80" />
        <div className="absolute -right-20 top-0 h-64 w-64 rounded-full bg-bloomora-rose/15 blur-3xl" />
        <div className="absolute -left-16 top-1/3 h-56 w-56 rounded-full bg-bloomora-lilac/12 blur-3xl" />
      </div>

      <main className="app-shell-padding--dashboard mx-auto w-full max-w-[1184px] pb-8">
        <article
          className={cn(
            'bloomora-elevated-panel app-principal-card mt-6 overflow-hidden ring-1 ring-[color:var(--bloomora-border)] max-[599px]:mt-4',
          )}
        >
          <div className="flex flex-wrap items-center gap-3">
            <BackButton
              parentTo="/app"
              parentLabel="Hoy"
              className="shrink-0"
            />
            <h1 className="app-fluid-title font-bold tracking-tight text-bloomora-deep">
              Editar Perfil
            </h1>
          </div>

          {isLoading ? (
            <p className="mt-8 text-center text-sm text-bloomora-text-muted">
              Cargando perfil…
            </p>
          ) : profile ? (
            <form
              onSubmit={handleSave}
              className="mt-6 flex flex-col gap-8 sm:mt-8"
            >
              <section aria-labelledby="profile-user-heading">
                <h2
                  id="profile-user-heading"
                  className="sr-only text-base font-semibold text-bloomora-deep"
                >
                  Perfil del usuario
                </h2>
                <div className="flex flex-col gap-6 sm:flex-row sm:items-start sm:gap-8">
                  <div className="mx-auto shrink-0 sm:mx-0">
                    <div className="relative">
                      <div className="h-32 w-32 overflow-hidden rounded-full bg-[color:var(--bloomora-surface-2)] ring-4 ring-bloomora-lavender-100 shadow-[0_8px_28px_rgba(124,107,181,0.2)] sm:h-36 sm:w-36">
                        <BloomoraImage
                          src={circleSrc}
                          alt=""
                          size="thumb"
                          className="h-full w-full object-cover object-center"
                        />
                      </div>
                    </div>
                  </div>

                  <div className="min-w-0 flex-1 space-y-4">
                    <div>
                      <label
                        htmlFor={nameId}
                        className="mb-1.5 block text-xs font-semibold text-bloomora-text-muted sm:text-sm"
                      >
                        Nombre
                      </label>
                      <input
                        id={nameId}
                        value={name}
                        onChange={(e) => setName(e.target.value)}
                        autoComplete="name"
                        className="bloomora-form-input w-full rounded-full border border-[color:var(--bloomora-border)] px-4 py-2.5 text-sm font-medium text-bloomora-deep ring-1 ring-[color:var(--bloomora-border)] transition placeholder:text-bloomora-text-muted/60 focus:border-bloomora-lilac/45 focus:outline-none focus:ring-2 focus:ring-bloomora-lilac/35 sm:py-3 sm:text-[0.9375rem]"
                      />
                    </div>
                    <div>
                      <label
                        htmlFor={cedulaId}
                        className="mb-1.5 block text-xs font-semibold text-bloomora-text-muted sm:text-sm"
                      >
                        Cédula (solo números)
                      </label>
                      <input
                        id={cedulaId}
                        type="text"
                        inputMode="numeric"
                        value={cedula}
                        onChange={(e) => setCedula(e.target.value)}
                        autoComplete="off"
                        className="bloomora-form-input w-full rounded-full border border-[color:var(--bloomora-border)] px-4 py-2.5 text-sm font-medium text-bloomora-deep ring-1 ring-[color:var(--bloomora-border)] transition placeholder:text-bloomora-text-muted/60 focus:border-bloomora-lilac/45 focus:outline-none focus:ring-2 focus:ring-bloomora-lilac/35 sm:py-3 sm:text-[0.9375rem]"
                      />
                    </div>
                    <div>
                      <label
                        htmlFor={emailId}
                        className="mb-1.5 block text-xs font-semibold text-bloomora-text-muted sm:text-sm"
                      >
                        Correo electrónico
                      </label>
                      <input
                        id={emailId}
                        type="email"
                        value={email}
                        onChange={(e) => setEmail(e.target.value)}
                        autoComplete="email"
                        className="bloomora-form-input w-full rounded-full border border-[color:var(--bloomora-border)] px-4 py-2.5 text-sm font-medium text-bloomora-deep ring-1 ring-[color:var(--bloomora-border)] transition placeholder:text-bloomora-text-muted/60 focus:border-bloomora-lilac/45 focus:outline-none focus:ring-2 focus:ring-bloomora-lilac/35 sm:py-3 sm:text-[0.9375rem]"
                      />
                    </div>

                    {saveError ? (
                      <p className="text-sm font-medium text-red-600" role="alert">
                        {saveError}
                      </p>
                    ) : null}

                    <div className="flex flex-col gap-3 pt-1 sm:flex-row sm:flex-wrap sm:justify-end">
                      <Button
                        type="button"
                        variant="outline"
                        className="order-2 border-[color:var(--bloomora-border)] text-bloomora-deep hover:bg-[color:var(--bloomora-surface-3)] sm:order-1"
                        onClick={handleCancel}
                      >
                        Cancelar
                      </Button>
                      <Button
                        type="submit"
                        variant="primary"
                        className="order-1 gap-2 sm:order-2"
                        disabled={updateMut.isPending || themeSaving}
                      >
                        <span aria-hidden className="text-base leading-none">
                          💾
                        </span>
                        {updateMut.isPending ? 'Guardando…' : 'Guardar cambios'}
                      </Button>
                    </div>
                  </div>
                </div>
              </section>

              <section
                className="border-t border-[color:var(--bloomora-border)] pt-8"
                aria-labelledby="profile-custom-heading"
              >
                <h2
                  id="profile-custom-heading"
                  className="text-base font-bold text-bloomora-deep sm:text-lg"
                >
                  Personalización
                </h2>

                <div className="mt-5">
                  <ThemeSelector
                    preference={themePref}
                    effectiveThemeId={resolveEffectiveThemeId(themePref)}
                    saving={themeSaving}
                    saved={
                      serializeThemePreference(themePref) ===
                      serializeThemePreference(savedThemeRef.current)
                    }
                    onChange={handleThemePreference}
                    onSave={() => void handleSaveThemeOnly()}
                  />
                </div>

                <fieldset className="mt-8">
                  <legend className="text-xs font-semibold uppercase tracking-wide text-bloomora-text-muted">
                    Tamaño de letra
                  </legend>
                  <p className="mt-1 text-xs text-bloomora-text-muted">
                    Se guarda solo en este dispositivo (ideal para ajustar el celular sin cambiar tu PC).
                  </p>
                  <div className="mt-3 grid grid-cols-[repeat(auto-fit,minmax(6.5rem,1fr))] gap-2">
                    {FONT_SCALE_OPTIONS.map((opt) => {
                      const active = fontScale === opt.id
                      return (
                        <button
                          key={opt.id}
                          type="button"
                          aria-pressed={active}
                          onClick={() => {
                            setFontScale(opt.id)
                            applyFontScale(opt.id)
                          }}
                          className={cn(
                            'rounded-xl border px-3 py-2 text-xs font-semibold transition',
                            active
                              ? 'border-transparent bg-[color:var(--bloomora-accent-bg)] text-[color:var(--bloomora-accent-on)] shadow-sm'
                              : 'border-[color:var(--bloomora-border)] bg-bloomora-white text-bloomora-deep hover:border-bloomora-lilac/60',
                          )}
                        >
                          {opt.label}
                        </button>
                      )
                    })}
                  </div>
                </fieldset>

                <fieldset className="mt-8">
                  <legend className="text-xs font-semibold uppercase tracking-wide text-bloomora-text-muted">
                    Avatar
                  </legend>
                  <div className="mt-3 flex flex-wrap gap-3">
                    {AVATAR_OPTIONS.map((opt) => {
                      const selected = avatarId === opt.id
                      return (
                        <button
                          key={opt.id}
                          type="button"
                          title={opt.label}
                          aria-label={opt.label}
                          aria-pressed={selected}
                          onClick={() => setAvatarId(opt.id)}
                          className={cn(
                            'relative aspect-square w-[3.25rem] overflow-hidden rounded-2xl ring-2 ring-offset-2 ring-offset-bloomora-blush transition hover:scale-[1.03] active:scale-95 sm:w-14',
                            selected
                              ? 'ring-bloomora-violet/70 shadow-md'
                              : 'ring-[color:var(--bloomora-border)] hover:ring-bloomora-lilac/40',
                          )}
                        >
                          <BloomoraImage
                            src={opt.image ?? ''}
                            alt=""
                            size="thumb"
                            className="h-full w-full object-cover object-center"
                          />
                          {selected ? (
                            <span
                              className="absolute right-0.5 top-0.5 flex h-4 w-4 items-center justify-center rounded-full bg-[color:var(--bloomora-accent-bg)] text-[10px] font-bold text-[color:var(--bloomora-accent-on)] shadow-sm"
                              aria-hidden
                            >
                              ✓
                            </span>
                          ) : null}
                        </button>
                      )
                    })}
                  </div>
                </fieldset>
              </section>

              {isBloomoraNativeApp() ? (
                <NativeAlertsSection className="border-t border-[color:var(--bloomora-border)] pt-8" />
              ) : null}

              <section
                className="border-t border-[color:var(--bloomora-border)] pt-8"
                aria-labelledby="profile-agenda-notify-heading"
              >
                <h2
                  id="profile-agenda-notify-heading"
                  className="text-base font-bold text-bloomora-deep sm:text-lg"
                >
                  Avisos de agenda
                </h2>
                <p className="mt-2 max-w-prose text-sm leading-relaxed text-bloomora-text-muted">
                  Cuando termine un bloque del día de hoy, Bloomora puede vibrar, reproducir un sonido breve,
                  mostrarte un mensaje y, si el navegador lo permite, enviar una notificación.
                </p>
                <div className="mt-4 flex flex-wrap items-center justify-between gap-3 rounded-2xl bg-bloomora-lavender-100/85 px-4 py-3.5 ring-1 ring-[color:var(--bloomora-border)]">
                  <div className="min-w-0">
                    <p className="text-sm font-semibold text-bloomora-deep">
                      Avisos al terminar un bloque
                    </p>
                    <p className="mt-0.5 text-xs text-bloomora-text-muted">
                      Puedes cambiarlo cuando quieras.
                    </p>
                  </div>
                  <button
                    type="button"
                    role="switch"
                    aria-checked={profile.notify_agenda_block_end !== false}
                    disabled={updateMut.isPending}
                    onClick={() => {
                      const wasOn = profile.notify_agenda_block_end !== false
                      updateMut.mutate(
                        { notify_agenda_block_end: !wasOn },
                        {
                          onSuccess: () =>
                            showToast(
                              wasOn
                                ? 'Avisos de bloque desactivados'
                                : 'Avisos de bloque activados',
                            ),
                          onError: (err) =>
                            showToast(
                              err instanceof Error
                                ? err.message
                                : 'No se pudo guardar la preferencia.',
                            ),
                        },
                      )
                    }}
                    className={cn(
                      'relative h-8 w-[3.25rem] shrink-0 rounded-full transition focus:outline-none focus-visible:ring-2 focus-visible:ring-bloomora-lilac/50 disabled:opacity-50',
                      profile.notify_agenda_block_end !== false
                        ? 'bg-bloomora-violet shadow-inner'
                        : 'bg-bloomora-line/50',
                    )}
                  >
                    <span
                      className={cn(
                        'absolute top-1 flex h-6 w-6 rounded-full bg-[color:var(--bloomora-surface-1)] shadow-sm transition-transform',
                        profile.notify_agenda_block_end !== false
                          ? 'left-1 translate-x-[1.35rem]'
                          : 'left-1 translate-x-0',
                      )}
                      aria-hidden
                    />
                    <span className="sr-only">
                      {profile.notify_agenda_block_end !== false
                        ? 'Desactivar avisos al terminar bloques'
                        : 'Activar avisos al terminar bloques'}
                    </span>
                  </button>
                </div>
                {profile.notify_agenda_block_end !== false &&
                (isBloomoraNativeApp() ||
                  (typeof Notification !== 'undefined' &&
                    Notification.permission === 'default')) ? (
                  <button
                    type="button"
                    className="mt-3 text-left text-xs font-semibold text-bloomora-violet underline-offset-2 hover:underline"
                    onClick={() => void enableBloomoraPush()}
                  >
                    {isBloomoraNativeApp()
                      ? 'Activar notificaciones del celular'
                      : 'Permitir notificaciones del navegador en este dispositivo'}
                  </button>
                ) : null}
              </section>
            </form>
          ) : (
            <p className="mt-8 text-center text-sm text-bloomora-text-muted">
              No pudimos cargar tu perfil. Vuelve a entrar desde Comenzar.
            </p>
          )}

          <div className="mt-10 border-t border-[color:var(--bloomora-border)] pt-6">
            <button
              type="button"
              onClick={handleDeleteAccount}
              className="inline-flex items-center gap-2 text-sm font-semibold text-bloomora-violet/90 transition hover:text-red-600"
            >
              <TrashIcon className="text-bloomora-violet/70" />
              Cerrar sesión
            </button>
          </div>
        </article>
      </main>
    </div>
  )
}
