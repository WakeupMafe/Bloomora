let currentUtterance: SpeechSynthesisUtterance | null = null
let retryTimer: ReturnType<typeof setTimeout> | null = null
let audioEl: HTMLAudioElement | null = null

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

/** Voz nativa de Android (plugin BloomoraTts). Devuelve false si no pudo sonar. */
function speakNative(text: string): Promise<boolean> {
  const cap = nativeCapacitor()
  if (!cap?.nativePromise) return Promise.resolve(false)
  return cap
    .nativePromise('BloomoraTts', 'speak', {
      text,
      lang: 'en-US',
      rate: 0.95,
    })
    .then(
      () => true,
      () => false,
    )
}

/** TTS por audio (funciona en WebView Android aunque speechSynthesis falle). */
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

function startUtterance(text: string): void {
  const synth = window.speechSynthesis
  const utterance = new SpeechSynthesisUtterance(text)
  utterance.lang = 'en-US'
  utterance.rate = 0.95
  utterance.volume = 1
  const voice = pickEnglishVoice(loadVoices())
  if (voice) utterance.voice = voice
  utterance.onend = () => {
    if (currentUtterance === utterance) currentUtterance = null
  }
  utterance.onerror = () => {
    if (currentUtterance === utterance) currentUtterance = null
  }
  currentUtterance = utterance
  synth.speak(utterance)
  if (synth.paused) synth.resume()
}

function waitForVoices(ms = 800): Promise<SpeechSynthesisVoice[]> {
  const existing = loadVoices()
  if (existing.length > 0) return Promise.resolve(existing)
  if (typeof window === 'undefined' || !('speechSynthesis' in window)) {
    return Promise.resolve([])
  }
  return new Promise((resolve) => {
    const done = () => {
      window.speechSynthesis.removeEventListener('voiceschanged', onChange)
      resolve(loadVoices())
    }
    const onChange = () => done()
    window.speechSynthesis.addEventListener('voiceschanged', onChange)
    window.setTimeout(done, ms)
  })
}

/** Detiene cualquier pronunciación en curso (nativa, audio o web). */
export function stopSpeaking(): void {
  if (typeof window === 'undefined') return
  if (retryTimer != null) {
    clearTimeout(retryTimer)
    retryTimer = null
  }
  const cap = nativeCapacitor()
  if (cap?.nativePromise) {
    void cap.nativePromise('BloomoraTts', 'stop', {}).catch(() => undefined)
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

async function speakWebReliable(trimmed: string): Promise<void> {
  if (typeof window === 'undefined') return

  // 1) Intentar speechSynthesis con voces listas.
  if ('speechSynthesis' in window) {
    await waitForVoices()
    const synth = window.speechSynthesis
    if (retryTimer != null) {
      clearTimeout(retryTimer)
      retryTimer = null
    }
    synth.cancel()
    await new Promise((r) => setTimeout(r, 60))
    startUtterance(trimmed)

    const ok = await new Promise<boolean>((resolve) => {
      retryTimer = setTimeout(() => {
        retryTimer = null
        resolve(synth.speaking || synth.pending)
      }, 280)
    })
    if (ok) return
  }

  // 2) Fallback audio TTS (APK WebView suele necesitar esto).
  await speakViaAudio(trimmed)
}

/** Pronuncia `text` en inglés. Seguro de llamar desde un click del usuario. */
export function speakEnglishWord(text: string): void {
  const trimmed = text.trim()
  if (!trimmed) return
  if (nativeCapacitor()) {
    void speakNative(trimmed).then((ok) => {
      if (!ok) void speakWebReliable(trimmed)
    })
    return
  }
  void speakWebReliable(trimmed)
}
