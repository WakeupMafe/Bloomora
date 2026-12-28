import sparkleSrc from '@/assets/taskCompleteSparkle.mp3'

const STORAGE_KEY = 'bloomora:task-complete-sound-enabled'
const SPARKLE_VOLUME = 0.55

let sparkleAudio: HTMLAudioElement | null = null

function getSparkleAudio(): HTMLAudioElement {
  if (!sparkleAudio) {
    sparkleAudio = new Audio(sparkleSrc)
    sparkleAudio.preload = 'auto'
    sparkleAudio.volume = SPARKLE_VOLUME
  }
  return sparkleAudio
}

/** Preferencia del sonido al completar una tarea. Activa si aún no se guardó. */
export function isTaskCompleteSoundEnabled(): boolean {
  if (typeof localStorage === 'undefined') return true
  try {
    const raw = localStorage.getItem(STORAGE_KEY)
    if (raw == null) return true
    return raw !== '0' && raw !== 'false'
  } catch {
    return true
  }
}

export function setTaskCompleteSoundEnabled(enabled: boolean): void {
  if (typeof localStorage === 'undefined') return
  try {
    localStorage.setItem(STORAGE_KEY, enabled ? '1' : '0')
  } catch {
    /* ignore */
  }
}

/** Reproduce el brillito si la preferencia está activa. */
export function playTaskCompleteSound(): void {
  if (!isTaskCompleteSoundEnabled()) return
  try {
    const audio = getSparkleAudio()
    audio.currentTime = 0
    audio.volume = SPARKLE_VOLUME
    void audio.play().catch(() => {})
  } catch {
    /* ignore */
  }
}
