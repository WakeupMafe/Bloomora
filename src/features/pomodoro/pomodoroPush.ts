import type { PomodoroPhase } from '@/features/pomodoro/pomodoroSettings'
import { phaseLabel } from '@/features/pomodoro/pomodoroSettings'
import type { PushItem } from '@/lib/push/bloomoraPush'

const TAG = 'bloomora-pomodoro'
const URL = '/app/pomodoro'

/** Aviso nativo al finalizar la fase actual (AlarmManager / LocalNotifications). */
export function buildPomodoroPushItems(
  phase: PomodoroPhase,
  endsAt: number,
): PushItem[] {
  const label = phaseLabel(phase)
  return [
    {
      sendAt: endsAt,
      title:
        phase === 'focus'
          ? '¡Bloque de trabajo terminado! 🍅'
          : `${label} terminado`,
      body:
        phase === 'focus'
          ? 'Has completado tu sesión de concentración. ¡Es momento de descansar!'
          : 'Descanso listo. Toca para volver a tu Pomodoro.',
      tag: TAG,
      url: URL,
    },
  ]
}
