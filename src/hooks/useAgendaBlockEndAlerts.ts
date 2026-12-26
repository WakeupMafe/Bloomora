import type { AgendaTask } from '@/data/dashboardMock'

export type AgendaBlockEndPrompt = {
  taskId: string
  title: string
  endMin: number
}

/**
 * Avisos de fin de bloque desactivados: solo se avisa el inicio de la tarea.
 * Se conserva la firma para no romper importaciones existentes.
 */
export function useAgendaBlockEndAlerts(
  _dayKey: string,
  _tasks: AgendaTask[],
  _opts: { enabled: boolean },
) {
  return {
    blockEndPrompt: null as AgendaBlockEndPrompt | null,
    dismissBlockEndPrompt: () => {},
    rescanBlockEnds: () => {},
  }
}
