export type GoalAlarmSoundId = 'amanecer' | 'campana' | 'clasica' | 'cristal' | 'suave'

export const GOAL_ALARM_SOUNDS = [
  { id: 'amanecer', label: 'Amanecer' },
  { id: 'campana', label: 'Campana' },
  { id: 'clasica', label: 'Clásica' },
  { id: 'cristal', label: 'Cristal' },
  { id: 'suave', label: 'Suave' },
] as const

const LOOP_MS = 2400
const LOOP_CAP_MS = 90_000

type AudioContextCtor = typeof AudioContext

type LiveVoice = {
  osc: OscillatorNode
  gain: GainNode
}

let audioCtx: AudioContext | null = null
let loopTimer: number | null = null
let capTimer: number | null = null
const liveVoices: LiveVoice[] = []

function audioContextConstructor(): AudioContextCtor | null {
  if (typeof window === 'undefined') return null
  const w = window as Window & { webkitAudioContext?: AudioContextCtor }
  return window.AudioContext ?? w.webkitAudioContext ?? null
}

function unlockAudioFromGesture() {
  const ctx = getAudioContext()
  if (ctx?.state === 'suspended') void ctx.resume()
}

if (typeof window !== 'undefined') {
  const unlock = () => unlockAudioFromGesture()
  // Varios gestos: el primero a veces no basta en WebView Android.
  window.addEventListener('pointerdown', unlock, { capture: true })
  window.addEventListener('touchstart', unlock, { capture: true })
  window.addEventListener('keydown', unlock, { capture: true })
  document.addEventListener('visibilitychange', () => {
    if (document.visibilityState === 'visible') unlockAudioFromGesture()
  })
}

function getAudioContext(): AudioContext | null {
  const Ctor = audioContextConstructor()
  if (!Ctor) return null
  if (!audioCtx || audioCtx.state === 'closed') audioCtx = new Ctor()
  if (audioCtx.state === 'suspended') void audioCtx.resume()
  return audioCtx
}

function buzz(): void {
  try {
    navigator.vibrate?.([220, 120, 220, 120, 320])
  } catch {
    /* ignore */
  }
}

function silenceLiveVoices() {
  const now = audioCtx?.currentTime ?? 0
  for (const voice of liveVoices) {
    try {
      voice.gain.gain.cancelScheduledValues(now)
      const current = Math.max(voice.gain.gain.value, 0.0001)
      voice.gain.gain.setValueAtTime(current, now)
      voice.gain.gain.exponentialRampToValueAtTime(0.0001, now + 0.04)
      voice.osc.stop(now + 0.05)
    } catch {
      try {
        voice.osc.stop()
      } catch {
        /* oscilador ya detenido */
      }
    }
    try {
      voice.osc.disconnect()
      voice.gain.disconnect()
    } catch {
      /* nodos ya desconectados */
    }
  }
  liveVoices.length = 0
}

function tone(
  ctx: AudioContext,
  freq: number,
  type: OscillatorType,
  start: number,
  duration: number,
  peak: number,
) {
  const osc = ctx.createOscillator()
  const gain = ctx.createGain()
  osc.type = type
  osc.frequency.setValueAtTime(freq, start)
  const attack = Math.min(0.04, duration * 0.25)
  gain.gain.setValueAtTime(0.0001, start)
  gain.gain.exponentialRampToValueAtTime(Math.max(peak, 0.0002), start + attack)
  gain.gain.exponentialRampToValueAtTime(0.0001, start + duration)
  osc.connect(gain)
  gain.connect(ctx.destination)
  osc.start(start)
  osc.stop(start + duration + 0.02)
  const voice: LiveVoice = { osc, gain }
  liveVoices.push(voice)
  osc.onended = () => {
    const index = liveVoices.indexOf(voice)
    if (index >= 0) liveVoices.splice(index, 1)
  }
}

function playCycle(id: string) {
  const ctx = getAudioContext()
  if (!ctx) return
  const t = ctx.currentTime + 0.02

  switch (normalizeSoundId(id)) {
    case 'amanecer':
      // Arpegio cálido ascendente C5–E5–G5–C6.
      tone(ctx, 523.25, 'sine', t, 0.55, 0.16)
      tone(ctx, 659.25, 'sine', t + 0.22, 0.55, 0.15)
      tone(ctx, 783.99, 'sine', t + 0.44, 0.55, 0.14)
      tone(ctx, 1046.5, 'sine', t + 0.66, 0.7, 0.13)
      break
    case 'campana':
      // Dos campanadas suaves: fundamental + octava.
      tone(ctx, 660, 'sine', t, 0.95, 0.14)
      tone(ctx, 1320, 'sine', t, 0.7, 0.05)
      tone(ctx, 660, 'sine', t + 0.85, 0.95, 0.12)
      tone(ctx, 1320, 'sine', t + 0.85, 0.7, 0.045)
      break
    case 'clasica':
      tone(ctx, 880, 'square', t, 0.16, 0.12)
      tone(ctx, 880, 'square', t + 0.32, 0.16, 0.12)
      break
    case 'cristal':
      tone(ctx, 1046, 'triangle', t, 0.38, 0.13)
      tone(ctx, 1318, 'triangle', t + 0.28, 0.38, 0.12)
      tone(ctx, 1568, 'triangle', t + 0.56, 0.5, 0.11)
      break
    case 'suave':
      tone(ctx, 440, 'sine', t, 1.7, 0.08)
      tone(ctx, 554, 'sine', t, 1.7, 0.07)
      tone(ctx, 659, 'sine', t, 1.7, 0.06)
      break
  }
}

function normalizeSoundId(id: string): GoalAlarmSoundId {
  if (
    id === 'amanecer' ||
    id === 'campana' ||
    id === 'clasica' ||
    id === 'cristal' ||
    id === 'suave'
  ) {
    return id
  }
  return 'amanecer'
}

export function previewGoalAlarmSound(id: string): void {
  playCycle(id)
}

export function startGoalAlarmLoop(id: string): void {
  stopGoalAlarmLoop()
  const soundId = normalizeSoundId(id)
  buzz()
  const ctx = getAudioContext()
  const kick = () => {
    playCycle(soundId)
    buzz()
  }
  if (ctx?.state === 'suspended') {
    void ctx.resume().then(kick).catch(kick)
  } else {
    kick()
  }
  loopTimer = window.setInterval(kick, LOOP_MS)
  capTimer = window.setTimeout(() => stopGoalAlarmLoop(), LOOP_CAP_MS)
}

export function stopGoalAlarmLoop(): void {
  if (loopTimer != null) {
    window.clearInterval(loopTimer)
    loopTimer = null
  }
  if (capTimer != null) {
    window.clearTimeout(capTimer)
    capTimer = null
  }
  silenceLiveVoices()
}
