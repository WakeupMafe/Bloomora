import { Button } from '@/components/ui/Button'
import { useAppUpdate } from '@/hooks/useAppUpdate'

export function AppUpdateBanner() {
  const { updateAvailable, dismiss, reload } = useAppUpdate()
  if (!updateAvailable) return null

  return (
    <div
      className="fixed inset-x-3 z-50 rounded-[18px] bg-bloomora-white shadow-[0_14px_40px_rgba(91,74,140,0.16)] ring-1 ring-[color:var(--bloomora-border)] bottom-[calc(72px+env(safe-area-inset-bottom,0px)+12px)] min-[600px]:inset-x-auto min-[600px]:right-6 min-[600px]:bottom-[max(1.5rem,env(safe-area-inset-bottom,0px))]"
      role="status"
      aria-live="polite"
    >
      <div className="flex items-center gap-2.5 p-3">
        <div className="min-w-0 flex-1">
          <p className="text-sm font-bold leading-tight text-bloomora-deep">
            Hay una versión nueva de Bloomora
          </p>
        </div>
        <Button size="sm" className="shrink-0" onClick={reload}>
          Actualizar
        </Button>
        <button
          type="button"
          aria-label="Cerrar"
          onClick={dismiss}
          className="grid size-10 shrink-0 place-items-center rounded-full text-lg leading-none text-bloomora-text-muted transition hover:bg-bloomora-mist"
        >
          ✕
        </button>
      </div>
    </div>
  )
}
