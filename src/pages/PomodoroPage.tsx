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
        embedded ? "min-h-full" : "min-h-dvh",
      )}
    >
      <div
        className={cn(
          "mx-auto w-full px-5 min-[600px]:px-8 min-[1024px]:w-[80%] min-[1024px]:px-0",
          embedded
            ? "pb-[calc(2rem+env(safe-area-inset-bottom,0px))] pt-5 min-[1024px]:pt-10"
            : "pb-16 pt-6 min-[1024px]:pt-10",
        )}
      >
        <header className="flex items-start gap-3">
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

        <div className="mt-8 min-[1024px]:mt-12">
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
