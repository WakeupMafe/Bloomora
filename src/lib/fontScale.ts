export type FontScaleId = 'xs' | 'sm' | 'md' | 'lg'

export const FONT_SCALE_OPTIONS: ReadonlyArray<{
  id: FontScaleId
  label: string
  px: number
}> = [
  { id: 'xs', label: 'Muy pequeña', px: 13.5 },
  { id: 'sm', label: 'Pequeña', px: 14.5 },
  { id: 'md', label: 'Normal', px: 16 },
  { id: 'lg', label: 'Grande', px: 17 },
]

const STORAGE_KEY = 'bloomora:font-scale'

function isFontScaleId(value: string | null): value is FontScaleId {
  return value === 'xs' || value === 'sm' || value === 'md' || value === 'lg'
}

export function readFontScale(): FontScaleId {
  if (typeof window === 'undefined') return 'md'
  try {
    const raw = window.localStorage.getItem(STORAGE_KEY)
    return isFontScaleId(raw) ? raw : 'md'
  } catch {
    return 'md'
  }
}

export function applyFontScale(id: FontScaleId): void {
  if (typeof document === 'undefined') return
  const opt = FONT_SCALE_OPTIONS.find((item) => item.id === id)
  if (!opt || opt.id === 'md') {
    document.documentElement.style.removeProperty('font-size')
  } else {
    document.documentElement.style.fontSize = `${opt.px}px`
  }
  try {
    window.localStorage.setItem(STORAGE_KEY, id)
  } catch {
    // ignore storage errors
  }
}

export function initFontScale(): void {
  const id = readFontScale()
  if (id !== 'md') {
    applyFontScale(id)
  }
}
