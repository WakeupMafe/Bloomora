import { createPortal } from 'react-dom'
import { FlashcardsPipContent } from '@/features/flashcards/pip/FlashcardsPipContent'
import { useFlashcardsPip } from '@/features/flashcards/pip/FlashcardsPipContext'

export function FlashcardsPipHost() {
  const { pipWindow } = useFlashcardsPip()
  if (!pipWindow) return null
  return createPortal(<FlashcardsPipContent />, pipWindow.document.body)
}
