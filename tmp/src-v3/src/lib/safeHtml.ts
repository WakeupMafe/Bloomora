import DOMPurify from 'dompurify'

const NOTE_FORBID_TAGS = [
  'script', 'style', 'iframe', 'frame', 'frameset', 'object', 'embed', 'applet',
  'svg', 'math', 'form', 'input', 'button', 'textarea', 'select', 'option',
  'link', 'meta', 'base', 'video', 'audio', 'source', 'track', 'picture',
  'noscript', 'template', 'dialog',
]

const NOTE_FORBID_ATTR = [
  'srcset', 'formaction', 'action', 'ping', 'poster', 'background',
  'xlink:href', 'id', 'name', 'target',
]

const DATA_IMAGE_SRC = /^data:image\/(?:png|jpe?g|webp|gif);base64,[a-z0-9+/=\s]+$/i
const SAFE_HREF = /^\s*(?:https?:|mailto:|tel:)/i
const UNSAFE_STYLE =
  /url\s*\(|expression\s*\(|@import|javascript:|behavior\s*:|-moz-binding|position\s*:\s*fixed/i

function supabaseOrigin(): string | null {
  try {
    const raw = import.meta.env.VITE_SUPABASE_URL
    return raw ? new URL(raw).origin : null
  } catch {
    return null
  }
}

/** img[src]: solo data:image base64 (apuntes viejos) o https del Storage de Supabase. */
function isSafeNoteImageSrc(src: string): boolean {
  const value = src.trim()
  if (DATA_IMAGE_SRC.test(value)) return true
  const origin = supabaseOrigin()
  if (!origin) return false
  try {
    const url = new URL(value)
    return (
      url.protocol === 'https:' &&
      url.origin === origin &&
      url.pathname.startsWith('/storage/v1/')
    )
  } catch {
    return false
  }
}

DOMPurify.addHook('uponSanitizeAttribute', (node, data) => {
  if (data.attrName === 'href' && !SAFE_HREF.test(data.attrValue)) {
    data.keepAttr = false
  }
  if (
    data.attrName === 'src' &&
    node.nodeName === 'IMG' &&
    !isSafeNoteImageSrc(data.attrValue)
  ) {
    data.keepAttr = false
  }
  if (data.attrName === 'style' && UNSAFE_STYLE.test(data.attrValue)) {
    data.keepAttr = false
  }
})

DOMPurify.addHook('afterSanitizeAttributes', (node) => {
  if (node.nodeName === 'A' && node.hasAttribute('href')) {
    node.setAttribute('rel', 'noopener noreferrer')
    node.setAttribute('target', '_blank')
  }
})

/** Apuntes: conserva style, class, data-*, contenteditable e img[src] seguros; quita on*, javascript:, formularios, svg, iframe. */
export function sanitizeNoteHtml(html: string): string {
  return DOMPurify.sanitize(html, {
    FORBID_TAGS: NOTE_FORBID_TAGS,
    FORBID_ATTR: NOTE_FORBID_ATTR,
    ADD_ATTR: ['contenteditable', 'draggable'],
    ADD_URI_SAFE_ATTR: ['contenteditable', 'draggable'],
  })
}

/** Flashcards: solo el marcado que usa el editor (incluye data-no-auto-list). */
export function sanitizeFlashcardHtmlStrict(html: string): string {
  return DOMPurify.sanitize(html, {
    ALLOWED_TAGS: ['strong', 'b', 'br', 'ol', 'li', 'div', 'p'],
    ALLOWED_ATTR: ['class', 'data-no-auto-list'],
    ALLOW_DATA_ATTR: false,
  })
}
