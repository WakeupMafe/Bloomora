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

/** Pronuncia `text` en inglés. Seguro de llamar desde un click del usuario. */
export function speakEnglishWord(text: string): void {
  const trimmed = text.trim();
  if (
    !trimmed ||
    typeof window === "undefined" ||
    !("speechSynthesis" in window)
  ) {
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
