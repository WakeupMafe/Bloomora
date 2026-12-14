let currentUtterance: SpeechSynthesisUtterance | null = null
let retryTimer: ReturnType<typeof setTimeout> | null = null
let audioEl: HTMLAudioElement | null = null
let speakToken = 0

function pickEnglishVoice(
  voices: SpeechSynthesisVoice[],
): SpeechSynthesisVoice | undefined {
  const prefs = ['en-US', 'en-GB', 'en-AU', 'en']
  for (const prefix of prefs) {
    const match = voices.find((voice) =>
      voice.lang.toLowerCase().startsWith(prefix.toLowerCase()),
    )
    if (match) return match
  }
  return undefined
}

function loadVoices(): SpeechSynthesisVoice[] {
  if (typeof window === 'undefined' || !('speechSynthesis' in window)) {
    return []
  }
  return window.speechSynthesis.getVoices()
}

if (typeof window !== 'undefined' && 'speechSynthesis' in window) {
  loadVoices()
  window.speechSynthesis.addEventListener('voiceschanged', () => {
    loadVoices()
  })
}

/** TTS por audio (respaldo si speechSynthesis no suena). */
function speakViaAudio(text: string): Promise<boolean> {
  if (typeof window === 'undefined') return Promise.resolve(false)
  try {
    if (audioEl) {
      audioEl.pause()
      audioEl.src = ''
      audioEl = null
    }
    const q = encodeURIComponent(text.slice(0, 180))
    const url = `https://translate.googleapis.com/translate_tts?ie=UTF-8&client=gtx&tl=en&q=${q}`
    const audio = new Audio(url)
    audioEl = audio
    audio.preload = 'auto'
    return audio
      .play()
      .then(() => true)
      .catch(() => false)
  } catch {
    return Promise.resolve(false)
  }
}

/** speechSynthesis inmediato; true solo si la voz realmente empezó (onstart). */
function speakViaSynth(text: string): Promise<boolean> {
  if (typeof window === 'undefined' || !('speechSynthesis' in window)) {
    return Promise.resolve(false)
  }
  return new Promise<boolean>((resolve) => {
    let settled = false
    const finish = (ok: boolean) => {
      if (settled) return
      settled = true
      if (retryTimer != null) {
        clearTimeout(retryTimer)
        retryTimer = null
      }
      resolve(ok)
    }
    try {
      const synth = window.speechSynthesis
      synth.cancel()
      const utterance = new SpeechSynthesisUtterance(text)
      utterance.lang = 'en-US'
      utterance.rate = 0.95
      utterance.volume = 1
      const voice = pickEnglishVoice(loadVoices())
      if (voice) utterance.voice = voice
      utterance.onstart = () => finish(true)
      utterance.onend = () => {
        if (currentUtterance === utterance) currentUtterance = null
        finish(true)
      }
      utterance.onerror = (event) => {
        if (currentUtterance === utterance) currentUtterance = null
        const err = (event as SpeechSynthesisErrorEvent).error
        finish(err === 'canceled' || err === 'interrupted')
      }
      currentUtterance = utterance
      synth.speak(utterance)
      if (synth.paused) synth.resume()
      retryTimer = setTimeout(() => {
        retryTimer = null
        if (!settled) {
          try {
            synth.cancel()
          } catch {
            /* ignore */
          }
        }
        finish(false)
      }, 1500)
    } catch {
      finish(false)
    }
  })
}

/** Detiene cualquier pronunciación en curso (audio o web). */
export function stopSpeaking(): void {
  if (typeof window === 'undefined') return
  speakToken += 1
  if (retryTimer != null) {
    clearTimeout(retryTimer)
    retryTimer = null
  }
  if (audioEl) {
    try {
      audioEl.pause()
      audioEl.src = ''
    } catch {
      /* ignore */
    }
    audioEl = null
  }
  if ('speechSynthesis' in window) window.speechSynthesis.cancel()
}

/** Las cartas son de inglés: se reproduce salvo que el texto sea claramente español. */
export function shouldAutoSpeak(text: string): boolean {
  const t = text.trim()
  if (!t || !/[a-z]/i.test(t)) return false
  return !/[áéíóúñ¿¡]/i.test(t)
}

/** Pronuncia `text` en inglés. Seguro de llamar desde un click del usuario. */
export function speakEnglishWord(text: string): void {
  const trimmed = text.trim()
  if (!trimmed) return
  speakToken += 1
  const token = speakToken
  void speakViaSynth(trimmed).then((ok) => {
    if (!ok && token === speakToken) void speakViaAudio(trimmed)
  })
}
