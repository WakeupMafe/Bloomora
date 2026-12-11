import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import { RouterProvider } from 'react-router-dom'
import { AppProviders } from '@/app/providers/AppProviders'
import { appRouter } from '@/app/router'
import { reloadOnceForStaleChunk } from '@/lib/chunkLoadRecovery'
import { initFontScale } from '@/lib/fontScale'
import { registerBloomoraServiceWorker } from '@/lib/push/bloomoraPush'
import '@/styles/globals.css'

initFontScale()

// Tras deploy, Vite dispara esto cuando un preload de chunk falla.
// No limpiar el flag aquí: si el boot falla otra vez, evita loop infinito.
window.addEventListener('vite:preloadError', (event) => {
  event.preventDefault()
  reloadOnceForStaleChunk('vite:preloadError')
})

const scheduleBloomoraServiceWorker = () => {
  if (typeof window.requestIdleCallback === 'function') {
    window.requestIdleCallback(() => {
      void registerBloomoraServiceWorker()
    })
  } else {
    window.setTimeout(() => {
      void registerBloomoraServiceWorker()
    }, 2000)
  }
}

if (document.readyState === 'complete') {
  scheduleBloomoraServiceWorker()
} else {
  window.addEventListener('load', scheduleBloomoraServiceWorker, { once: true })
}

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <AppProviders>
      <RouterProvider router={appRouter} />
    </AppProviders>
  </StrictMode>,
)
