export function isDocumentPipSupported(): boolean {
  return typeof window !== 'undefined' && 'documentPictureInPicture' in window
}

function copyAppStylesTo(target: Document) {
  for (const sheet of Array.from(document.styleSheets)) {
    try {
      const css = Array.from(sheet.cssRules)
        .map((rule) => rule.cssText)
        .join('\n')
      const style = target.createElement('style')
      style.textContent = css
      target.head.appendChild(style)
    } catch {
      const node = sheet.ownerNode
      if (node instanceof HTMLLinkElement && node.href) {
        const link = target.createElement('link')
        link.rel = 'stylesheet'
        link.href = node.href
        target.head.appendChild(link)
      }
    }
  }
  target.documentElement.className = document.documentElement.className
  target.documentElement.setAttribute(
    'style',
    document.documentElement.getAttribute('style') ?? '',
  )
  target.documentElement.lang = document.documentElement.lang || 'es'
  target.body.className = document.body.className
  target.body.style.margin = '0'
}

export async function openFlashcardsPipWindow(): Promise<Window | null> {
  const api = window.documentPictureInPicture
  if (!api) return null
  const pip = await api.requestWindow({ width: 380, height: 560 })
  copyAppStylesTo(pip.document)
  return pip
}
