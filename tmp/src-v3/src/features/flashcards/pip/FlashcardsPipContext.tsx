import {
  createContext,
  useCallback,
  useContext,
  useMemo,
  useState,
  type ReactNode,
} from 'react'
import { useBloomoraToast } from '@/contexts/BloomoraToastContext'
import {
  isDocumentPipSupported,
  openFlashcardsPipWindow,
} from '@/features/flashcards/pip/openFlashcardsPip'

export type FlashcardsPipTab = 'decks' | 'add'

type FlashcardsPipContextValue = {
  isSupported: boolean
  pipWindow: Window | null
  tab: FlashcardsPipTab
  setTab: (tab: FlashcardsPipTab) => void
  openPip: (tab?: FlashcardsPipTab) => Promise<void>
  closePip: () => void
}

const FlashcardsPipContext = createContext<FlashcardsPipContextValue | null>(null)

export function FlashcardsPipProvider({ children }: { children: ReactNode }) {
  const { showToast } = useBloomoraToast()
  const [pipWindow, setPipWindow] = useState<Window | null>(null)
  const [tab, setTab] = useState<FlashcardsPipTab>('decks')
  const isSupported = isDocumentPipSupported()

  const closePip = useCallback(() => {
    pipWindow?.close()
    setPipWindow(null)
  }, [pipWindow])

  const openPip = useCallback(
    async (nextTab: FlashcardsPipTab = 'decks') => {
      setTab(nextTab)
      if (pipWindow && !pipWindow.closed) {
        pipWindow.focus()
        return
      }
      try {
        const pip = await openFlashcardsPipWindow()
        if (!pip) {
          showToast('Tu navegador no permite ventanas flotantes. Usa Chrome o Edge en computador.')
          return
        }
        pip.addEventListener('pagehide', () => setPipWindow(null))
        setPipWindow(pip)
      } catch {
        showToast('No se pudo abrir la ventana flotante.')
      }
    },
    [pipWindow, showToast],
  )

  const value = useMemo(
    () => ({ isSupported, pipWindow, tab, setTab, openPip, closePip }),
    [isSupported, pipWindow, tab, openPip, closePip],
  )

  return (
    <FlashcardsPipContext.Provider value={value}>
      {children}
    </FlashcardsPipContext.Provider>
  )
}

export function useFlashcardsPip(): FlashcardsPipContextValue {
  const ctx = useContext(FlashcardsPipContext)
  if (!ctx) throw new Error('useFlashcardsPip debe usarse dentro de FlashcardsPipProvider')
  return ctx
}
