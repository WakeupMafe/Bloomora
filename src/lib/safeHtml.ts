import DOMPurify from 'dompurify'

/** Apuntes: quita vectores peligrosos y deja style, class, data-* e img[src]. */
export function sanitizeNoteHtml(html: string): string {
  return DOMPurify.sanitize(html, {
    FORBID_TAGS: [
      'script',
      'style',
      'iframe',
      'object',
      'embed',
      'svg',
      'math',
      'form',
      'link',
      'meta',
    ],
    FORBID_ATTR: ['srcset'],
  })
}

/** Flashcards: solo el marcado que usa el editor (incluye data-no-auto-list). */
export function sanitizeFlashcardHtmlStrict(html: string): string {
  return DOMPurify.sanitize(html, {
    ALLOWED_TAGS: ['strong', 'b', 'br', 'ol', 'li', 'div', 'p'],
    ALLOWED_ATTR: ['class', 'data-no-auto-list'],
  })
}
