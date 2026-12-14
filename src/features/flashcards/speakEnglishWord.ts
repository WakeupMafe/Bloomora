let currentUtterance: SpeechSynthesisUtterance | null = null
let retryTimer: ReturnType<typeof setTimeout> | null = null
let audioEl: HTMLAudioElement | null = null
let speakToken = 0

type NativeCapacitor = {
  isNativePlatform?: () => boolean
  nativePromise?: (
    plugin: string,
    method: string,
    options?: Record<string, unknown>,
  ) => Promise<unknown>
}

/** Capacitor global (solo existe dentro de la app Android nativa). */
function nativeCapacitor(): NativeCapacitor | null {
  if (typeof window === 'undefined') return null
  const cap = (window as unknown as { Capacitor?: NativeCapacitor }).Capacitor
  if (!cap || typeof cap.nativePromise !== 'function') return null
  if (typeof cap.isNativePlatform === 'function' && !cap.isNativePlatform()) {
    return null
  }
  return cap
}

/** Voz nativa de Android (plugin BloomoraTts). false si no pudo sonar. */
function speakNative(text: string): Promise<boolean> {
  const cap = nativeCapacitor()
  if (!cap) return Promise.resolve(false)
  return new Promise<boolean>((resolve) => {
    let settled = false
    const timer = setTimeout(() => {
      void cap.nativePromise?.('BloomoraTts', 'stop', {})?.catch(() => undefined)
      finish(false)
    }, 2500)
    function finish(ok: boolean) {
      if (settled) return
      settled = true
      clearTimeout(timer)
      resolve(ok)
    }
    try {
      cap.nativePromise!('BloomoraTts', 'speak', {
        text: text.slice(0, 400),
        lang: 'en-US',
        rate: 0.95,
      }).then(
        () => finish(true),
        () => finish(false),
      )
    } catch {
      finish(false)
    }
  })
}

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

/** Detiene cualquier pronunciación en curso (nativa, audio o web). */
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
  const cap = nativeCapacitor()
  if (cap?.nativePromise) {
    void cap.nativePromise('BloomoraTts', 'stop', {}).catch(() => undefined)
  }
  if ('speechSynthesis' in window) window.speechSynthesis.cancel()
}

/** Las cartas son de inglés: se reproduce salvo que el texto sea claramente español. */
export function shouldAutoSpeak(text: string): boolean {
  const t = text.trim()
  if (!t || !/[a-z]/i.test(t)) return false
  return !/[áéíóúñ¿¡]/i.test(t)
}

/** Pronuncia `text` en inglés. Nativo primero en la APK; en web, igual que C16. */
export function speakEnglishWord(text: string): void {
  const trimmed = text.trim()
  if (!trimmed) return
  speakToken += 1
  const token = speakToken
  const speakWeb = () => {
    void speakViaSynth(trimmed).then((ok) => {
      if (!ok && token === speakToken) void speakViaAudio(trimmed)
    })
  }
  if (nativeCapacitor()) {
    void speakNative(trimmed).then((ok) => {
      if (!ok && token === speakToken) speakWeb()
    })
    return
  }
  speakWeb()
}
