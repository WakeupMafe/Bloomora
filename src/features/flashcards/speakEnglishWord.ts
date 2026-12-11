let currentUtterance: SpeechSynthesisUtterance | null = null;
let retryTimer: ReturnType<typeof setTimeout> | null = null;

function pickEnglishVoice(
  voices: SpeechSynthesisVoice[],
): SpeechSynthesisVoice | undefined {
  const prefs = ["en-US", "en-GB", "en-AU", "en"];
  for (const prefix of prefs) {
    const match = voices.find((voice) =>
      voice.lang.toLowerCase().startsWith(prefix.toLowerCase()),
    );
    if (match) return match;
  }
  return undefined;
}

function loadVoices(): SpeechSynthesisVoice[] {
  if (typeof window === "undefined" || !("speechSynthesis" in window)) {
    return [];
  }
  return window.speechSynthesis.getVoices();
}

if (typeof window !== "undefined" && "speechSynthesis" in window) {
  loadVoices();
  window.speechSynthesis.addEventListener("voiceschanged", () => {
    loadVoices();
  });
}

function startUtterance(text: string): void {
  const synth = window.speechSynthesis;
  const utterance = new SpeechSynthesisUtterance(text);
  utterance.lang = "en-US";
  utterance.rate = 0.95;
  utterance.volume = 1;
  const voice = pickEnglishVoice(loadVoices());
  if (voice) utterance.voice = voice;
  utterance.onend = () => {
    if (currentUtterance === utterance) currentUtterance = null;
  };
  utterance.onerror = () => {
    if (currentUtterance === utterance) currentUtterance = null;
  };
  currentUtterance = utterance;
  synth.speak(utterance);
  if (synth.paused) synth.resume();
}

type NativeCapacitor = {
  isNativePlatform?: () => boolean;
  nativePromise?: (
    plugin: string,
    method: string,
    options?: Record<string, unknown>,
  ) => Promise<unknown>;
};

/** Capacitor global (solo existe dentro de la app Android nativa). */
function nativeCapacitor(): NativeCapacitor | null {
  if (typeof window === "undefined") return null;
  const cap = (window as unknown as { Capacitor?: NativeCapacitor }).Capacitor;
  if (!cap || typeof cap.nativePromise !== "function") return null;
  if (typeof cap.isNativePlatform === "function" && !cap.isNativePlatform()) {
    return null;
  }
  return cap;
}

/** Voz nativa de Android (plugin BloomoraTts). Devuelve false si no pudo sonar. */
function speakNative(text: string): Promise<boolean> {
  const cap = nativeCapacitor();
  if (!cap?.nativePromise) return Promise.resolve(false);
  return cap
    .nativePromise("BloomoraTts", "speak", {
      text,
      lang: "en-US",
      rate: 0.95,
    })
    .then(
      () => true,
      () => false,
    );
}

/** Detiene cualquier pronunciación en curso (nativa o web). */
export function stopSpeaking(): void {
  if (typeof window === "undefined") return;
  if (retryTimer != null) {
    clearTimeout(retryTimer);
    retryTimer = null;
  }
  const cap = nativeCapacitor();
  if (cap?.nativePromise) {
    void cap.nativePromise("BloomoraTts", "stop", {}).catch(() => undefined);
  }
  if ("speechSynthesis" in window) window.speechSynthesis.cancel();
}

/** Las cartas son de inglés: se reproduce salvo que el texto sea claramente español. */
export function shouldAutoSpeak(text: string): boolean {
  const t = text.trim();
  if (!t || !/[a-z]/i.test(t)) return false;
  return !/[áéíóúñ¿¡]/i.test(t);
}

/** Pronuncia `text` en inglés. Seguro de llamar desde un click del usuario. */
export function speakEnglishWord(text: string): void {
  const trimmed = text.trim();
  if (!trimmed) return;
  if (nativeCapacitor()) {
    void speakNative(trimmed).then((ok) => {
      if (!ok) speakWeb(trimmed);
    });
    return;
  }
  speakWeb(trimmed);
}

function speakWeb(trimmed: string): void {
  if (typeof window === "undefined" || !("speechSynthesis" in window)) {
    return;
  }

  const synth = window.speechSynthesis;
  if (retryTimer != null) {
    clearTimeout(retryTimer);
    retryTimer = null;
  }

  synth.cancel();
  startUtterance(trimmed);

  retryTimer = setTimeout(() => {
    retryTimer = null;
    if (!synth.speaking && !synth.pending) {
      startUtterance(trimmed);
    } else if (synth.paused) {
      synth.resume();
    }
  }, 100);
}
