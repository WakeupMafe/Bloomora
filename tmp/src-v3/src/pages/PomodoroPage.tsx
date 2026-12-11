import { useEffect } from "react";
import { BackButton } from "@/components/navigation/BackButton";
import {
  PomodoroTimer,
  PomodoroTimerView,
} from "@/features/pomodoro/PomodoroTimer";
import type { PomodoroTimerController } from "@/hooks/usePomodoroTimer";
import { registerPomodoroAlarmUnlock } from "@/utils/pomodoroAlarmSound";
import { cn } from "@/utils/cn";

export function PomodoroPage({
  embedded = false,
  controller,
}: {
  embedded?: boolean;
  controller?: PomodoroTimerController;
}) {
  useEffect(() => {
    registerPomodoroAlarmUnlock();
  }, []);

  return (
    <div
      className={cn(
        "w-full text-bloomora-text",
        embedded
          ? "min-h-full min-[1024px]:flex min-[1024px]:h-full min-[1024px]:max-h-full min-[1024px]:min-h-0 min-[1024px]:flex-col min-[1024px]:overflow-hidden"
          : "min-h-dvh",
      )}
    >
      <div
        className={cn(
          "mx-auto w-full px-5 min-[600px]:px-8 min-[1024px]:w-[80%] min-[1024px]:px-0",
          embedded
            ? "pb-[calc(2rem+env(safe-area-inset-bottom,0px))] pt-5 min-[1024px]:flex min-[1024px]:h-full min-[1024px]:max-h-full min-[1024px]:min-h-0 min-[1024px]:flex-col min-[1024px]:overflow-hidden min-[1024px]:pb-5 min-[1024px]:pt-5"
            : "pb-16 pt-6 min-[1024px]:pt-10",
        )}
      >
        <header className="flex shrink-0 items-start gap-3">
          {!embedded ? (
            <BackButton
              parentTo="/app/study-tools"
              parentLabel="Herramientas"
            />
          ) : null}
          <div className="min-w-0">
            <h1 className="font-bold tracking-tight text-bloomora-deep text-[clamp(1.4rem,1.1rem+1.2vw,2.1rem)]">
              Pomodoro
            </h1>
            <p className="mt-1 max-w-xl text-sm leading-relaxed text-bloomora-text-muted"></p>
          </div>
        </header>

        <div
          className={cn(
            "mt-8 min-[1024px]:mt-12",
            embedded &&
              "min-[1024px]:mt-4 min-[1024px]:min-h-0 min-[1024px]:flex-1 min-[1024px]:overflow-hidden",
          )}
        >
          {controller ? (
            <PomodoroTimerView controller={controller} compact={embedded} />
          ) : (
            <PomodoroTimer compact={embedded} />
          )}
        </div>
      </div>
    </div>
  );
}
