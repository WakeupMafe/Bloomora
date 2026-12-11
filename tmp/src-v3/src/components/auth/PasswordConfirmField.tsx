import { useState } from 'react'
import iconEye from '@/assets/svg/icon_eye.svg'
import iconEyeOff from '@/assets/svg/icon_eye_off.svg'

type PasswordConfirmFieldProps = {
  value: string
  onChange: (value: string) => void
  id: string
  placeholder?: string
}

export function PasswordConfirmField({
  value,
  onChange,
  id,
  placeholder,
}: PasswordConfirmFieldProps) {
  const [visible, setVisible] = useState(false)

  return (
    <>
      <label className="auth-flow__label" htmlFor={id}>
        Confirmar contraseña
      </label>
      <div className="auth-flow__field">
        <input
          id={id}
          type={visible ? 'text' : 'password'}
          autoComplete="new-password"
          value={value}
          onChange={(e) => onChange(e.target.value)}
          placeholder={placeholder ?? 'Repite tu contraseña'}
        />
        <button
          type="button"
          className="grid h-12 w-12 shrink-0 place-items-center rounded-xl"
          aria-pressed={visible}
          aria-label={visible ? 'Ocultar contraseña' : 'Mostrar contraseña'}
          onMouseDown={(e) => e.preventDefault()}
          onClick={() => setVisible((v) => !v)}
        >
          <img
            src={visible ? iconEyeOff : iconEye}
            alt=""
            width={24}
            height={24}
            aria-hidden
          />
        </button>
      </div>
    </>
  )
}
