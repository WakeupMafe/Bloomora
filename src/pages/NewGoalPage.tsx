import { type FormEvent, useEffect, useMemo, useRef, useState } from "react";
import { useNavigate, useSearchParams } from "react-router-dom";
import bunnyThink1xWebp from "@/assets/bloomy/bunny_think_1x.webp";
import bunnyThink2xWebp from "@/assets/bloomy/bunny_think_2x.webp";
import { Button } from "@/components/ui/Button";
import { useBloomoraToast } from "@/contexts/BloomoraToastContext";
import { useUserPhone } from "@/contexts/UserPhoneContext";
import { addDaysYmd, bogotaYmd } from "@/features/goals/goalProgress";
import { GoalReminderEditor } from "@/features/goals/GoalReminderEditor";
import {
  CATEGORY_ICON,
  GoalLineIcon,
  goalIconFor,
} from "@/features/goals/GoalLineIcon";
import {
  CATEGORY_MEASURE_OPTIONS,
  DEFAULT_DAILY_TARGET,
  DEFAULT_MACRO_TARGETS,
  formatMeasureNumber,
  GOAL_CATEGORIAS,
  GOAL_CATEGORIA_HINTS,
  MACRO_KEYS,
  MACRO_LABELS,
  MACRO_SHORT,
  suggestCategoria,
  type GoalCategoria,
  type GoalMeasureDirection,
  type MacroKey,
  type MeasureOption,
} from "@/features/goals/goalMeasure";
import {
  getDefaultTrackerColorId,
  TRACKER_SWATCHES,
} from "@/features/goals/trackerColorPalette";
import { useProPaywall } from "@/features/pro/ProPaywallContext";
import {
  useBloomoraGoals,
  useInsertGoalMutation,
} from "@/hooks/useBloomoraGoals";
import { FREE_LIMITS, useBloomoraPro } from "@/hooks/useBloomoraPro";
import { minutesFromTimeInput } from "@/utils/agendaTime";
import { cn } from "@/utils/cn";

/** C11: asistente horizontal de 5 pasos. */
const TOTAL_STEPS = 5;
const AUTO_ADVANCE_MS = 250;
const MAX_TITLE = 60;
const DAY_SUGGESTIONS = [7, 21, 30, 66];
const WEEK_SUGGESTIONS = [2, 3, 4, 5];

type Suggestion = {
  title: string;
  categoria: GoalCategoria;
  optionId: string;
};

const SUGGESTIONS: Suggestion[] = [
  { title: "Tomar agua", categoria: "Salud y bienestar", optionId: "water" },
  { title: "Leer", categoria: "Estudio", optionId: "pages" },
  { title: "Seguir mi dieta", categoria: "Alimentación", optionId: "macros" },
  { title: "Correr", categoria: "Ejercicio", optionId: "distance" },
  { title: "Meditar", categoria: "Salud y bienestar", optionId: "minutes" },
];

const STEP_TITLES = [
  "¿Qué quieres lograr?",
  "¿A qué categoría pertenece?",
  "¿Cómo vas a medirla?",
  "Meta diaria",
  "Resumen",
];

const STEP_KICKERS = [
  "Tu meta",
  "Categoría",
  "Medición",
  "Tu ritmo",
  "Casi lista",
];

const STEP_HELPERS = [
  "Escribe tu meta con tus palabras o elige una idea rápida.",
  "Elige el grupo que mejor describe tu meta.",
  "Elige cómo vas a registrar tu avance.",
  "Define cuánto vas a hacer y por cuánto tiempo.",
  "Revisa tu meta y créala.",
];

const titleInputClassName =
  "bloomora-form-input bloomora-new-goal-input w-full min-h-[3.4375rem] rounded-pill border border-bloomora-line/50 py-2.5 pl-[3.5rem] pr-[1.3125rem] text-base font-semibold text-bloomora-deep outline-none ring-bloomora-lilac/25 focus:ring-2";

const ctaRowClassName = "flex justify-end";

const ctaClassName = "w-full max-w-[21.625rem]";

function ideaChipClassName(active: boolean) {
  return cn(
    "inline-flex min-h-11 items-center gap-2 rounded-full py-[0.3125rem] pl-[0.375rem] pr-[1.125rem] text-sm font-bold ring-1 transition focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-bloomora-violet",
    active
      ? "bg-[color:var(--bloomora-surface-3)] text-bloomora-deep ring-[color:var(--bloomora-accent)]"
      : "bg-[color:var(--bloomora-surface-1)] text-bloomora-deep ring-[color:var(--bloomora-border)] hover:bg-[color:var(--bloomora-surface-3)]",
  );
}

const inputClassName =
  "bloomora-form-input bloomora-new-goal-input mt-2 w-full min-h-11 rounded-pill border border-bloomora-line/50 px-4 py-2.5 text-sm font-semibold text-bloomora-deep outline-none ring-bloomora-lilac/25 focus:ring-2";

const stepperInputClassName =
  "bloomora-form-input min-h-11 w-full min-w-0 flex-1 rounded-pill border border-bloomora-line/50 px-3 py-2.5 text-center text-base font-semibold tabular-nums text-bloomora-deep outline-none ring-bloomora-lilac/25 focus:ring-2";

const stepButtonClassName =
  "grid size-11 shrink-0 place-items-center rounded-full bg-bloomora-lavender-50 text-xl font-bold text-bloomora-deep ring-1 ring-bloomora-line/45 transition hover:bg-bloomora-blush focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-bloomora-violet";

const labelClassName = "text-xs font-semibold text-bloomora-text-muted";

const errorClassName =
  "mt-2 text-xs font-semibold text-[color:var(--bloomora-danger-fg)]";

const optionCardClassName = (active: boolean) =>
  cn(
    "flex min-h-11 w-full items-center gap-[0.8125rem] rounded-[1.3125rem] border px-[1.3125rem] py-[0.8125rem] text-left transition focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-bloomora-violet",
    active
      ? "border-[color:var(--bloomora-border-strong)] bg-[color:var(--bloomora-surface-3)]"
      : "border-[color:var(--bloomora-border)] bg-bloomora-white hover:bg-[color:var(--bloomora-surface-3)]/60",
  );

function chipClassName(active: boolean) {
  return cn(
    "inline-flex min-h-11 items-center rounded-full px-4 text-sm font-semibold ring-1 transition focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-bloomora-violet",
    active
      ? "bg-bloomora-lavender-50 text-bloomora-deep ring-bloomora-lilac/70"
      : "bg-bloomora-white text-bloomora-violet ring-bloomora-line/45 hover:bg-bloomora-blush/45",
  );
}

function parseAmount(raw: string): number {
  return Number(raw.trim().replace(",", "."));
}

function IconTile({ children }: { children: React.ReactNode }) {
  return (
    <span className="grid size-11 shrink-0 place-items-center rounded-[0.8125rem] bg-bloomora-blush text-bloomora-violet">
      {children}
    </span>
  );
}

type NumberStepperProps = {
  id: string;
  label: string;
  value: string;
  onChange: (value: string) => void;
  min?: number;
  max?: number;
  step?: number;
  suffix?: string;
  suggestions?: number[];
  error?: string;
};

function NumberStepper({
  id,
  label,
  value,
  onChange,
  min = 1,
  max,
  step = 1,
  suffix,
  suggestions,
  error,
}: NumberStepperProps) {
  const current = parseAmount(value);
  const errorId = `${id}-error`;
  const bump = (delta: number) => {
    const base = Number.isFinite(current) ? current : min;
    let next = Math.round((base + delta) * 100) / 100;
    if (next < min) next = min;
    if (max != null && next > max) next = max;
    onChange(String(next));
  };
  return (
    <div>
      <label htmlFor={id} className={labelClassName}>
        {label}
      </label>
      <div className="mt-2 flex items-center gap-2">
        <button
          type="button"
          onClick={() => bump(-step)}
          className={stepButtonClassName}
          aria-label={`Restar ${step} a: ${label}`}
        >
          −
        </button>
        <input
          id={id}
          type="text"
          inputMode="decimal"
          value={value}
          onChange={(e) => onChange(e.target.value)}
          aria-invalid={error ? true : undefined}
          aria-describedby={error ? errorId : undefined}
          className={stepperInputClassName}
        />
        <button
          type="button"
          onClick={() => bump(step)}
          className={stepButtonClassName}
          aria-label={`Sumar ${step} a: ${label}`}
        >
          +
        </button>
        {suffix ? (
          <span className="shrink-0 text-sm font-semibold text-bloomora-text-muted">
            {suffix}
          </span>
        ) : null}
      </div>
      {suggestions && suggestions.length > 0 ? (
        <div
          className="mt-2 flex flex-wrap gap-2"
          role="group"
          aria-label="Valores sugeridos"
        >
          {suggestions.map((n) => (
            <button
              key={n}
              type="button"
              onClick={() => onChange(String(n))}
              aria-pressed={current === n}
              className={chipClassName(current === n)}
            >
              {n}
            </button>
          ))}
        </div>
      ) : null}
      {error ? (
        <p id={errorId} className={errorClassName}>
          {error}
        </p>
      ) : null}
    </div>
  );
}

export function NewGoalPage() {
  const navigate = useNavigate();
  const [searchParams] = useSearchParams();
  const { showToast } = useBloomoraToast();
  const { cedula } = useUserPhone();
  const { isPro } = useBloomoraPro();
  const { openPaywall } = useProPaywall();
  const { data: existingGoals = [] } = useBloomoraGoals(cedula);
  const insertMut = useInsertGoalMutation(cedula);

  const prefillTitle = useMemo(
    () => searchParams.get("title")?.trim() ?? "",
    [searchParams],
  );

  const today = useMemo(() => bogotaYmd(), []);
  const minStart = addDaysYmd(today, -30);
  const maxStart = addDaysYmd(today, 365);

  const [step, setStep] = useState(1);
  const [title, setTitle] = useState(prefillTitle);
  const [titleTouched, setTitleTouched] = useState(false);
  const [categoria, setCategoria] = useState<GoalCategoria | null>(null);
  const [optionId, setOptionId] = useState<string | null>(null);
  const [unit, setUnit] = useState("");
  const [dailyTarget, setDailyTarget] = useState("");
  const [direction, setDirection] = useState<GoalMeasureDirection>("min");
  const [macroOn, setMacroOn] = useState<Record<MacroKey, boolean>>({
    protein: true,
    carbs: true,
    fat: true,
  });
  const [macroTargets, setMacroTargets] = useState<Record<MacroKey, string>>({
    protein: String(DEFAULT_MACRO_TARGETS.protein),
    carbs: String(DEFAULT_MACRO_TARGETS.carbs),
    fat: String(DEFAULT_MACRO_TARGETS.fat),
  });
  const [frequency, setFrequency] = useState<"daily" | "weekly">("daily");
  const [durationDays, setDurationDays] = useState("30");
  const [timesPerWeek, setTimesPerWeek] = useState("3");
  const [startDate, setStartDate] = useState(today);
  const [trackerColorId, setTrackerColorId] = useState(() =>
    getDefaultTrackerColorId("lavender"),
  );
  const [motivation, setMotivation] = useState("");
  const [reminder, setReminder] = useState({
    enabled: false,
    time: "07:30",
    days: [] as number[],
    sound: "amanecer",
  });
  const [submitted, setSubmitted] = useState(false);
  const [detailsOpen, setDetailsOpen] = useState(false);
  const advanceTimer = useRef<number | null>(null);
  const panelRefs = useRef<(HTMLElement | null)[]>([]);
  const [viewportHeight, setViewportHeight] = useState<number>();

  useEffect(() => {
    const panel = panelRefs.current[step - 1];
    if (!panel) return;
    const update = () => setViewportHeight(panel.offsetHeight);
    update();
    const observer = new ResizeObserver(update);
    observer.observe(panel);
    return () => observer.disconnect();
  }, [step]);

  useEffect(
    () => () => {
      if (advanceTimer.current != null) window.clearTimeout(advanceTimer.current);
    },
    [],
  );

  useEffect(() => {
    const panel = panelRefs.current[step - 1];
    const target = panel?.querySelector<HTMLElement>("[data-autofocus]");
    target?.focus({ preventScroll: true });
  }, [step]);

  const cleanTitle = title.trim();
  const suggestion = useMemo(() => suggestCategoria(cleanTitle), [cleanTitle]);
  const shownCategoria: GoalCategoria | null =
    categoria ?? suggestion?.categoria ?? null;
  const options: MeasureOption[] = shownCategoria
    ? CATEGORY_MEASURE_OPTIONS[shownCategoria]
    : [];
  const option = options.find((o) => o.id === optionId) ?? null;
  const goalIcon = goalIconFor(shownCategoria, option?.id);
  const unitLabel = unit.trim();
  const activeMacros = MACRO_KEYS.filter((k) => macroOn[k]);

  const titleError = !cleanTitle
    ? "Escribe el nombre de tu meta."
    : cleanTitle.length > MAX_TITLE
      ? `Usa máximo ${MAX_TITLE} caracteres.`
      : undefined;

  const targetErrors = useMemo(() => {
    const e: { amount?: string; unit?: string; macros?: string; freq?: string } =
      {};
    if (option?.kind === "amount") {
      const n = parseAmount(dailyTarget);
      if (!Number.isFinite(n) || n <= 0)
        e.amount = "La meta diaria debe ser mayor que 0.";
      if (!unitLabel) e.unit = "Escribe la unidad.";
    }
    if (option?.kind === "macros") {
      if (activeMacros.length === 0) e.macros = "Deja al menos un macro activo.";
      else if (
        activeMacros.some((k) => {
          const n = parseAmount(macroTargets[k]);
          return !Number.isFinite(n) || n <= 0;
        })
      )
        e.macros = "Cada macro activo necesita gramos mayores que 0.";
    }
    if (frequency === "daily") {
      const d = parseAmount(durationDays);
      if (!Number.isInteger(d) || d < 1 || d > 3650)
        e.freq = "Escribe entre 1 y 3650 días.";
    } else {
      const w = parseAmount(timesPerWeek);
      if (!Number.isInteger(w) || w < 1 || w > 7)
        e.freq = "Elige entre 1 y 7 veces por semana.";
    }
    return e;
  }, [
    option,
    dailyTarget,
    unitLabel,
    activeMacros,
    macroTargets,
    frequency,
    durationDays,
    timesPerWeek,
  ]);

  const startError = !/^\d{4}-\d{2}-\d{2}$/.test(startDate)
    ? "Elige una fecha de inicio."
    : startDate < minStart || startDate > maxStart
      ? "Elige una fecha entre hace 30 días y dentro de un año."
      : undefined;

  const goTo = (n: number) => {
    if (advanceTimer.current != null) window.clearTimeout(advanceTimer.current);
    setStep(Math.min(TOTAL_STEPS, Math.max(1, n)));
  };

  const autoAdvance = (n: number) => {
    if (advanceTimer.current != null) window.clearTimeout(advanceTimer.current);
    advanceTimer.current = window.setTimeout(() => {
      advanceTimer.current = null;
      setStep(n);
    }, AUTO_ADVANCE_MS);
  };

  const pickOption = (opt: MeasureOption) => {
    setOptionId(opt.id);
    const first = opt.units[0] ?? "";
    setUnit(first);
    setDailyTarget(first ? String(DEFAULT_DAILY_TARGET[first] ?? 1) : "1");
    setDirection("min");
  };

  const pickCategoria = (c: GoalCategoria) => {
    if (c !== categoria) setOptionId(null);
    setCategoria(c);
    autoAdvance(3);
  };

  const applySuggestion = (s: Suggestion) => {
    setTitle(s.title);
    setCategoria(s.categoria);
    const opt = CATEGORY_MEASURE_OPTIONS[s.categoria].find(
      (o) => o.id === s.optionId,
    );
    if (opt) pickOption(opt);
  };

  const nextFromTitle = () => {
    setTitleTouched(true);
    if (titleError) return;
    goTo(2);
  };

  const nextFromTargets = () => {
    setSubmitted(true);
    if (Object.keys(targetErrors).length > 0) return;
    setSubmitted(false);
    goTo(5);
  };

  const frequencyText =
    frequency === "daily"
      ? `${parseAmount(durationDays) || "…"} días`
      : `${parseAmount(timesPerWeek) || "…"} veces por semana`;

  const measureSummary = (() => {
    if (!option) return "";
    if (option.kind === "check") return "Cumplí / no cumplí";
    if (option.kind === "macros")
      return activeMacros
        .map((k) => `${MACRO_LABELS[k]} ${macroTargets[k]} g`)
        .join(" · ");
    const prefix = direction === "max" ? "Máximo " : "";
    return `${prefix}${formatMeasureNumber(parseAmount(dailyTarget) || 0)} ${unitLabel} al día`;
  })();

  const previewCaption = (() => {
    if (!option || option.kind === "check")
      return frequency === "daily"
        ? `0 de ${parseAmount(durationDays) || "…"} días`
        : `0 de ${parseAmount(timesPerWeek) || "…"} esta semana`;
    if (option.kind === "macros")
      return activeMacros
        .map((k) => `${MACRO_SHORT[k]} 0/${macroTargets[k]}`)
        .join(" · ")
        .concat(" g");
    return `0 de ${formatMeasureNumber(parseAmount(dailyTarget) || 0)} ${unitLabel} hoy`;
  })();

  const handleSubmit = (e: FormEvent) => {
    e.preventDefault();
    if (step !== TOTAL_STEPS) return;
    if (!isPro && existingGoals.length >= FREE_LIMITS.goals) {
      openPaywall("goals");
      return;
    }
    if (titleError) return goTo(1);
    if (!shownCategoria) return goTo(2);
    if (!option) return goTo(3);
    if (Object.keys(targetErrors).length > 0) {
      setSubmitted(true);
      return goTo(4);
    }
    if (startError) {
      setDetailsOpen(true);
      return;
    }
    if (insertMut.isPending) return;

    let target_value = 0;
    let freq: string;
    let end_date: string | null = null;
    let progress_label: string;
    if (frequency === "daily") {
      const days = parseAmount(durationDays);
      target_value = days;
      freq = "daily";
      end_date = addDaysYmd(startDate, days - 1);
      progress_label = `0 de ${days} días`;
    } else {
      const weekly = parseAmount(timesPerWeek);
      target_value = weekly;
      freq = `weekly:${weekly}`;
      progress_label = `0 de ${weekly} esta semana`;
    }

    const macro_targets =
      option.kind === "macros"
        ? Object.fromEntries(
            activeMacros.map((k) => [k, parseAmount(macroTargets[k])]),
          )
        : null;

    insertMut.mutate(
      {
        title: cleanTitle,
        icon: null,
        description: motivation.trim() || null,
        variant: "days",
        accent: "lavender",
        tracker_color_id: trackerColorId,
        progress_label,
        percent_display: 0,
        goal_type: "habit",
        target_value,
        current_value: 0,
        unit: null,
        frequency: freq,
        start_date: startDate,
        end_date,
        reminder_enabled: reminder.enabled,
        reminder_time_min: reminder.enabled
          ? minutesFromTimeInput(reminder.time)
          : null,
        reminder_days:
          reminder.enabled && reminder.days.length > 0 && reminder.days.length < 7
            ? reminder.days
            : null,
        reminder_sound: reminder.sound,
        categoria: shownCategoria,
        measure_kind: option.kind,
        measure_unit:
          option.kind === "amount" ? unitLabel : option.kind === "macros" ? "g" : null,
        daily_target: option.kind === "amount" ? parseAmount(dailyTarget) : null,
        macro_targets,
        measure_direction: option.kind === "amount" ? direction : "min",
      },
      {
        onSuccess: (goalId) => {
          showToast("¡Meta creada!");
          navigate(`/app/goals/${goalId}/tracker?nueva=1`);
        },
        onError: (err) => {
          const msg =
            err instanceof Error ? err.message : "No se pudo guardar la meta.";
          showToast(msg, { duration: 6000 });
        },
      },
    );
  };

  const panelProps = (n: number) => ({
    ref: (el: HTMLElement | null) => {
      panelRefs.current[n - 1] = el;
    },
    "aria-labelledby": `new-goal-step-${n}`,
    "aria-hidden": step !== n ? true : undefined,
    inert: step !== n ? true : undefined,
    className:
      "flex w-full shrink-0 flex-col gap-[clamp(1.3125rem,1rem+0.8vw,2.125rem)] px-[0.125rem] pb-[0.125rem]",
  });

  const stepHeading = (n: number) => (
    <div className="flex flex-col gap-2">
      <span className="inline-flex items-center gap-2 text-xs font-bold uppercase tracking-[0.08em] text-[color:var(--bloomora-accent)]">
        <span
          aria-hidden
          className="h-[0.1875rem] w-[1.3125rem] rounded-full bg-[linear-gradient(90deg,var(--bloomora-progress-from),var(--bloomora-progress-to))]"
        />
        {STEP_KICKERS[n - 1]}
      </span>
      <h2
        id={`new-goal-step-${n}`}
        className="text-[clamp(1.375rem,1.05rem+1.1vw,2.125rem)] font-bold leading-[1.12] text-bloomora-deep"
      >
        {STEP_TITLES[n - 1]}
      </h2>
      <p className="text-[clamp(0.875rem,0.8rem+0.3vw,1rem)] font-semibold leading-[1.45] text-[color:var(--bloomora-text-muted)]">
        {STEP_HELPERS[n - 1]}
      </p>
    </div>
  );

  const titlePill = cleanTitle ? (
    <p className="text-sm font-semibold text-bloomora-text-muted">
      {cleanTitle}
      {shownCategoria && step > 2 ? ` · ${shownCategoria}` : ""}
    </p>
  ) : null;

  return (
    <div className="bloomora-new-goal-page app-shell-padding app-content-fluid mx-auto flex min-h-dvh flex-col gap-[1.3125rem] bg-transparent pb-16">
      <header className="flex flex-col gap-[0.8125rem]">
        <div className="flex items-center justify-between gap-[0.8125rem]">
          <h1 className="app-fluid-title font-bold text-bloomora-deep">
            Nueva meta
          </h1>
          <p
            className="shrink-0 rounded-full border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] px-[0.8125rem] py-[0.3125rem] text-sm font-bold text-bloomora-violet"
            aria-live="polite"
          >
            Paso {step} de {TOTAL_STEPS}
          </p>
        </div>
        <div className="grid grid-cols-[1.618fr_1fr_1fr_1fr_1fr] gap-2" aria-hidden>
          {Array.from({ length: TOTAL_STEPS }, (_, i) => (
            <span
              key={i}
              className={cn(
                "h-2 rounded-full transition-colors duration-300",
                i < step
                  ? "bg-[color:var(--bloomora-accent)]"
                  : "bg-[color:var(--bloomora-surface-3)]",
              )}
            />
          ))}
        </div>
        {step > 1 ? (
          <button
            type="button"
            onClick={() => goTo(step - 1)}
            className="inline-flex min-h-11 w-fit items-center gap-2 rounded-full px-[0.8125rem] text-sm font-bold text-bloomora-violet transition hover:bg-[color:var(--bloomora-surface-3)]"
          >
            <GoalLineIcon name="back" className="size-[1.125rem]" />
            Atrás
          </button>
        ) : null}
      </header>

      <div className="flex flex-wrap items-start gap-[clamp(1.3125rem,1rem+1.4vw,2.125rem)]">
      <form
        noValidate
        onSubmit={handleSubmit}
        className="bloomora-new-goal-card app-principal-card order-2 min-w-0 overflow-hidden rounded-[clamp(1.3125rem,1rem+1.2vw,2.125rem)] bg-bloomora-white/95 p-[clamp(1.3125rem,0.9rem+1.8vw,3.4375rem)] shadow-bloomora-card ring-1 ring-bloomora-line/50 [flex:1.618_1_27.5rem]"
      >
        <div
          className="w-full overflow-hidden transition-[height] duration-300 ease-out motion-reduce:transition-none"
          style={{ height: viewportHeight }}
        >
        <div
          className="flex items-start transition-transform duration-300 ease-out motion-reduce:transition-none"
          style={{ transform: `translateX(-${(step - 1) * 100}%)` }}
        >
          {/* Paso 1 · Título */}
          <section {...panelProps(1)}>
            {stepHeading(1)}
            <div>
              <label htmlFor="new-goal-title" className={labelClassName}>
                Nombre de tu meta
              </label>
              <div className="relative mt-2">
              <svg
                aria-hidden
                viewBox="0 0 24 24"
                fill="none"
                stroke="currentColor"
                strokeWidth="1.8"
                strokeLinecap="round"
                strokeLinejoin="round"
                className="pointer-events-none absolute left-[1.3125rem] top-1/2 size-[1.3125rem] -translate-y-1/2 text-[color:var(--bloomora-accent)]"
              >
                <circle cx="12" cy="12" r="9" />
                <circle cx="12" cy="12" r="5" />
                <circle cx="12" cy="12" r="1.2" fill="currentColor" />
              </svg>
              <input
                id="new-goal-title"
                data-autofocus
                value={title}
                onChange={(e) => setTitle(e.target.value)}
                onKeyDown={(e) => {
                  if (e.key === "Enter") {
                    e.preventDefault();
                    nextFromTitle();
                  }
                }}
                autoComplete="off"
                aria-invalid={titleTouched && titleError ? true : undefined}
                aria-describedby={
                  titleTouched && titleError ? "new-goal-title-error" : undefined
                }
                className={titleInputClassName}
                placeholder="Ej: Seguir mi dieta"
              />
              </div>
              {titleTouched && titleError ? (
                <p id="new-goal-title-error" className={errorClassName}>
                  {titleError}
                </p>
              ) : null}
            </div>
            <div>
              <p className={labelClassName}>Ideas rápidas</p>
              <div
                className="mt-2 flex flex-wrap gap-2"
                role="group"
                aria-label="Ideas rápidas"
              >
                {SUGGESTIONS.map((s) => (
                  <button
                    key={s.title}
                    type="button"
                    onClick={() => applySuggestion(s)}
                    className={ideaChipClassName(cleanTitle === s.title)}
                  >
                    <span
                      aria-hidden
                      className="grid size-[1.875rem] shrink-0 place-items-center rounded-full bg-[color:var(--bloomora-surface-3)] text-[color:var(--bloomora-accent)]"
                    >
                      <GoalLineIcon
                        name={goalIconFor(s.categoria, s.optionId)}
                        className="size-[1.125rem]"
                      />
                    </span>
                    {s.title}
                  </button>
                ))}
              </div>
            </div>
            <div className="flex items-center gap-[0.8125rem] rounded-[1.3125rem] border border-[color:var(--bloomora-border)] bg-[linear-gradient(135deg,var(--bloomora-surface-1),var(--bloomora-surface-3))] px-[1.3125rem] py-[0.8125rem]">
              <span
                aria-hidden
                className="grid size-[2.125rem] shrink-0 place-items-center rounded-[0.8125rem] bg-[color:var(--bloomora-surface-1)] text-[color:var(--bloomora-accent)] shadow-[var(--bloomora-card-shadow)]"
              >
                <svg
                  viewBox="0 0 24 24"
                  fill="none"
                  stroke="currentColor"
                  strokeWidth="1.8"
                  strokeLinecap="round"
                  strokeLinejoin="round"
                  className="size-[1.125rem]"
                >
                  <path d="M12 3l1.8 5.2L19 10l-5.2 1.8L12 17l-1.8-5.2L5 10l5.2-1.8z" />
                </svg>
              </span>
              <div className="min-w-0">
                <p className="text-sm font-bold text-bloomora-deep">
                  Consejo de Bloomy
                </p>
                <p className="text-sm font-semibold leading-[1.4] text-[color:var(--bloomora-text-muted)]">
                  Las metas cortas y concretas son más fáciles de cumplir.
                </p>
              </div>
            </div>
            <div className={ctaRowClassName}>
              <Button size="lg" className={ctaClassName} onClick={nextFromTitle}>
                Siguiente
                <GoalLineIcon name="arrow" className="size-[1.3125rem]" />
              </Button>
            </div>
          </section>

          {/* Paso 2 · Categoría */}
          <section {...panelProps(2)}>
            {stepHeading(2)}
            {titlePill}
            <div
              role="radiogroup"
              aria-labelledby="new-goal-step-2"
              className="grid grid-cols-[repeat(auto-fit,minmax(min(100%,13rem),1fr))] gap-[0.8125rem]"
            >
              {GOAL_CATEGORIAS.map((c, i) => {
                const active = shownCategoria === c;
                return (
                  <button
                    key={c}
                    type="button"
                    role="radio"
                    aria-checked={active}
                    data-autofocus={i === 0 ? true : undefined}
                    onClick={() => pickCategoria(c)}
                    className={optionCardClassName(active)}
                  >
                    <IconTile>
                      <GoalLineIcon
                        name={CATEGORY_ICON[c]}
                        className="size-[1.625rem]"
                      />
                    </IconTile>
                    <span className="min-w-0">
                      <span className="block text-sm font-bold text-bloomora-deep">
                        {c}
                      </span>
                      <span className="block text-xs text-bloomora-text-muted">
                        {GOAL_CATEGORIA_HINTS[c]}
                      </span>
                    </span>
                  </button>
                );
              })}
            </div>
            {!categoria && suggestion ? (
              <p className="text-xs font-semibold text-bloomora-text-muted">
                Sugerida por «{suggestion.word}». Puedes cambiarla.
              </p>
            ) : null}
            {!categoria && suggestion ? (
              <div className={ctaRowClassName}>
                <Button
                  size="lg"
                  className={ctaClassName}
                  onClick={() => pickCategoria(suggestion.categoria)}
                >
                  Siguiente
                  <GoalLineIcon name="arrow" className="size-[1.3125rem]" />
                </Button>
              </div>
            ) : null}
          </section>

          {/* Paso 3 · Cómo se mide */}
          <section {...panelProps(3)}>
            {stepHeading(3)}
            {titlePill}
            <div
              role="radiogroup"
              aria-labelledby="new-goal-step-3"
              className="flex flex-col gap-[0.8125rem]"
            >
              {options.map((opt, i) => {
                const active = optionId === opt.id;
                return (
                  <button
                    key={opt.id}
                    type="button"
                    role="radio"
                    aria-checked={active}
                    data-autofocus={i === 0 ? true : undefined}
                    onClick={() => {
                      pickOption(opt);
                      autoAdvance(4);
                    }}
                    className={optionCardClassName(active)}
                  >
                    <IconTile>
                      <GoalLineIcon name={opt.icon} className="size-[1.625rem]" />
                    </IconTile>
                    <span className="min-w-0 flex-1">
                      <span className="block text-sm font-bold text-bloomora-deep">
                        {opt.label}
                      </span>
                      <span className="block text-xs text-bloomora-text-muted">
                        {opt.hint}
                      </span>
                    </span>
                    {active ? (
                      <GoalLineIcon
                        name="check"
                        className="size-[1.125rem] text-bloomora-violet"
                      />
                    ) : null}
                  </button>
                );
              })}
            </div>
          </section>

          {/* Paso 4 · Meta diaria */}
          <section {...panelProps(4)}>
            {stepHeading(4)}
            {titlePill}

            {option?.kind === "amount" ? (
              <div className="flex flex-col gap-[1.3125rem]">
                {option.allowDirection ? (
                  <fieldset className="m-0 min-w-0 border-0 p-0">
                    <legend className={labelClassName}>
                      ¿Tu meta de {option.label.toLowerCase()} es…?
                    </legend>
                    <div className="mt-2 grid grid-cols-2 gap-2 rounded-full bg-[color:var(--bloomora-surface-3)] p-1">
                      {(
                        [
                          ["min", "Meta a alcanzar"],
                          ["max", "Máximo (no pasar)"],
                        ] as const
                      ).map(([value, text]) => (
                        <button
                          key={value}
                          type="button"
                          aria-pressed={direction === value}
                          onClick={() => setDirection(value)}
                          className={cn(
                            "min-h-11 rounded-full px-[0.8125rem] text-sm font-bold transition",
                            direction === value
                              ? "bg-[color:var(--bloomora-accent-bg)] text-[color:var(--bloomora-accent-on)]"
                              : "text-bloomora-violet",
                          )}
                        >
                          {text}
                        </button>
                      ))}
                    </div>
                  </fieldset>
                ) : null}

                {option.units.length > 1 ? (
                  <div
                    className="flex flex-wrap gap-2"
                    role="group"
                    aria-label="Unidad"
                  >
                    {option.units.map((u) => (
                      <button
                        key={u}
                        type="button"
                        aria-pressed={unitLabel === u}
                        onClick={() => {
                          setUnit(u);
                          setDailyTarget(String(DEFAULT_DAILY_TARGET[u] ?? 1));
                        }}
                        className={chipClassName(unitLabel === u)}
                      >
                        {u}
                      </button>
                    ))}
                  </div>
                ) : null}

                {option.freeUnit ? (
                  <div>
                    <label htmlFor="new-goal-unit" className={labelClassName}>
                      Unidad
                    </label>
                    <input
                      id="new-goal-unit"
                      data-autofocus
                      value={unit}
                      onChange={(e) => setUnit(e.target.value)}
                      className={inputClassName}
                      placeholder="tareas, vasos, km…"
                    />
                    {submitted && targetErrors.unit ? (
                      <p className={errorClassName}>{targetErrors.unit}</p>
                    ) : null}
                  </div>
                ) : null}

                <NumberStepper
                  id="new-goal-daily"
                  label={
                    direction === "max"
                      ? `Máximo de ${option.label.toLowerCase()}`
                      : "¿Cuánto al día?"
                  }
                  value={dailyTarget}
                  onChange={setDailyTarget}
                  min={0}
                  step={(DEFAULT_DAILY_TARGET[unitLabel] ?? 1) >= 1000 ? 100 : 1}
                  suffix={unitLabel || undefined}
                  error={submitted ? targetErrors.amount : undefined}
                />
                {direction === "max" ? (
                  <p className="text-xs font-semibold text-bloomora-text-muted">
                    Si pasas el máximo, la meta se muestra en tono de alerta.
                  </p>
                ) : null}
              </div>
            ) : null}

            {option?.kind === "macros" ? (
              <div className="flex flex-col gap-[0.8125rem]">
                <p className={labelClassName}>
                  Apaga el macro que no quieras medir
                </p>
                {MACRO_KEYS.map((k) => (
                  <div
                    key={k}
                    className="flex items-center gap-[0.8125rem] rounded-[1.3125rem] border border-[color:var(--bloomora-border)] px-[0.8125rem] py-2"
                  >
                    <button
                      type="button"
                      role="switch"
                      aria-checked={macroOn[k]}
                      aria-label={`Medir ${MACRO_LABELS[k]}`}
                      onClick={() =>
                        setMacroOn((prev) => ({ ...prev, [k]: !prev[k] }))
                      }
                      className={cn(
                        "relative h-7 w-12 shrink-0 rounded-full transition",
                        macroOn[k]
                          ? "bg-[color:var(--bloomora-accent-bg)]"
                          : "bg-[color:var(--bloomora-surface-3)] ring-1 ring-[color:var(--bloomora-border)]",
                      )}
                    >
                      <span
                        className={cn(
                          "absolute top-1 size-5 rounded-full bg-bloomora-white shadow transition-[left]",
                          macroOn[k] ? "left-6" : "left-1",
                        )}
                      />
                    </button>
                    <span className="min-w-0 flex-1 text-sm font-bold text-bloomora-deep">
                      {MACRO_LABELS[k]}
                    </span>
                    <input
                      type="text"
                      inputMode="decimal"
                      disabled={!macroOn[k]}
                      value={macroTargets[k]}
                      onChange={(e) =>
                        setMacroTargets((prev) => ({
                          ...prev,
                          [k]: e.target.value,
                        }))
                      }
                      aria-label={`${MACRO_LABELS[k]} en gramos al día`}
                      className={cn(
                        stepperInputClassName,
                        "max-w-[5.5rem] flex-none disabled:opacity-45",
                      )}
                    />
                    <span className="text-sm font-semibold text-bloomora-text-muted">
                      g
                    </span>
                  </div>
                ))}
                {submitted && targetErrors.macros ? (
                  <p className={errorClassName}>{targetErrors.macros}</p>
                ) : null}
              </div>
            ) : null}

            <fieldset className="m-0 flex min-w-0 flex-col gap-[0.8125rem] border-0 p-0">
              <legend className={labelClassName}>¿Con qué frecuencia?</legend>
              <div className="mt-2 grid grid-cols-2 gap-2 rounded-full bg-[color:var(--bloomora-surface-3)] p-1">
                {(
                  [
                    ["daily", "Todos los días"],
                    ["weekly", "Veces por semana"],
                  ] as const
                ).map(([value, text]) => (
                  <button
                    key={value}
                    type="button"
                    aria-pressed={frequency === value}
                    data-autofocus={
                      value === "daily" && option?.kind === "check"
                        ? true
                        : undefined
                    }
                    onClick={() => setFrequency(value)}
                    className={cn(
                      "min-h-11 rounded-full px-[0.8125rem] text-sm font-bold transition",
                      frequency === value
                        ? "bg-[color:var(--bloomora-accent-bg)] text-[color:var(--bloomora-accent-on)]"
                        : "text-bloomora-violet",
                    )}
                  >
                    {text}
                  </button>
                ))}
              </div>
              {frequency === "daily" ? (
                <NumberStepper
                  id="new-goal-days"
                  label="¿Durante cuántos días?"
                  value={durationDays}
                  onChange={setDurationDays}
                  max={3650}
                  suffix="días"
                  suggestions={DAY_SUGGESTIONS}
                  error={submitted ? targetErrors.freq : undefined}
                />
              ) : (
                <NumberStepper
                  id="new-goal-weekly"
                  label="¿Cuántas veces por semana?"
                  value={timesPerWeek}
                  onChange={setTimesPerWeek}
                  max={7}
                  suffix="por semana"
                  suggestions={WEEK_SUGGESTIONS}
                  error={submitted ? targetErrors.freq : undefined}
                />
              )}
            </fieldset>

            <div className={ctaRowClassName}>
              <Button size="lg" className={ctaClassName} onClick={nextFromTargets}>
                Siguiente
                <GoalLineIcon name="arrow" className="size-[1.3125rem]" />
              </Button>
            </div>
          </section>

          {/* Paso 5 · Resumen y crear */}
          <section {...panelProps(5)}>
            {stepHeading(5)}
            <dl className="flex flex-col gap-[0.8125rem] rounded-[1.3125rem] border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] p-[1.3125rem]">
              <div className="flex items-center gap-[0.8125rem]">
                {shownCategoria ? (
                  <IconTile>
                    <GoalLineIcon
                      name={goalIcon}
                      className="size-[1.625rem]"
                    />
                  </IconTile>
                ) : null}
                <div className="min-w-0">
                  <dt className="sr-only">Meta</dt>
                  <dd className="truncate text-base font-bold text-bloomora-deep">
                    {cleanTitle || "Tu meta"}
                  </dd>
                  <dd className="text-xs font-semibold text-bloomora-text-muted">
                    {shownCategoria ?? "Sin categoría"}
                  </dd>
                </div>
              </div>
              <div className="flex justify-between gap-[0.8125rem] text-sm">
                <dt className="font-semibold text-bloomora-text-muted">
                  Cómo la mides
                </dt>
                <dd className="text-right font-bold text-bloomora-deep">
                  {measureSummary || "…"}
                </dd>
              </div>
              <div className="flex justify-between gap-[0.8125rem] text-sm">
                <dt className="font-semibold text-bloomora-text-muted">
                  Duración
                </dt>
                <dd className="text-right font-bold text-bloomora-deep">
                  {frequencyText}
                </dd>
              </div>
              <div className="flex flex-col gap-2 border-t border-[color:var(--bloomora-border)] pt-[0.8125rem]">
                <dt className="text-xs font-semibold text-bloomora-text-muted">
                  Vista previa en «Tus metas»:
                </dt>
                <dd className="flex flex-col gap-2">
                  <span className="text-sm font-bold tabular-nums text-bloomora-violet">
                    {previewCaption}
                  </span>
                  <span className="h-2 rounded-full bg-[color:var(--bloomora-surface-2)] ring-1 ring-[color:var(--bloomora-border)]" />
                </dd>
              </div>
            </dl>

            <section aria-label="Recordatorio tipo alarma">
              <GoalReminderEditor
                mode="inline"
                value={reminder}
                onChange={setReminder}
              />
            </section>

            <details
              open={detailsOpen}
              onToggle={(e) => setDetailsOpen(e.currentTarget.open)}
              className="group rounded-[1.3125rem] bg-bloomora-blush/30 ring-1 ring-bloomora-line/35"
            >
              <summary className="flex min-h-11 cursor-pointer list-none items-center gap-2 rounded-[1.3125rem] px-4 py-3 text-base font-bold text-bloomora-deep focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-bloomora-violet [&::-webkit-details-marker]:hidden">
                <span className="flex-1">Detalles opcionales</span>
                <GoalLineIcon
                  name="arrow"
                  className="size-[1.125rem] rotate-90 transition group-open:-rotate-90"
                />
              </summary>
              <div className="flex flex-col gap-[1.3125rem] px-4 pb-4">
                <div>
                  <label htmlFor="new-goal-start" className={labelClassName}>
                    ¿Desde cuándo?
                  </label>
                  <input
                    id="new-goal-start"
                    type="date"
                    value={startDate}
                    min={minStart}
                    max={maxStart}
                    onChange={(e) => setStartDate(e.target.value)}
                    aria-invalid={startError ? true : undefined}
                    className={inputClassName}
                  />
                  <p className="mt-2 text-xs text-bloomora-text-muted">
                    Podrás marcar avances desde esta fecha.
                  </p>
                  {startError ? (
                    <p className={errorClassName}>{startError}</p>
                  ) : null}
                </div>

                <fieldset className="m-0 min-w-0 border-0 p-0">
                  <legend className={labelClassName}>
                    Color de tus días cumplidos
                  </legend>
                  <div
                    role="radiogroup"
                    aria-label="Color de la meta"
                    className="mt-2 grid grid-cols-[repeat(auto-fill,minmax(2.75rem,1fr))] gap-2"
                  >
                    {TRACKER_SWATCHES.map((s, i) => (
                      <label
                        key={s.id}
                        className="relative grid place-items-center"
                      >
                        <input
                          type="radio"
                          name="goal-color"
                          value={s.id}
                          checked={trackerColorId === s.id}
                          onChange={() => setTrackerColorId(s.id)}
                          className="peer sr-only"
                        />
                        <span
                          aria-hidden
                          className="size-11 cursor-pointer rounded-full ring-2 ring-transparent ring-offset-2 ring-offset-bloomora-white transition peer-checked:ring-bloomora-deep peer-focus-visible:outline peer-focus-visible:outline-2 peer-focus-visible:outline-offset-4 peer-focus-visible:outline-bloomora-violet"
                          style={{
                            background: `linear-gradient(145deg, ${s.from}, ${s.to})`,
                          }}
                        />
                        <span className="sr-only">
                          {s.family === "pastel" ? "Pastel" : "Vibrante"} {i + 1}
                        </span>
                      </label>
                    ))}
                  </div>
                </fieldset>

                <div>
                  <label
                    htmlFor="new-goal-motivation"
                    className={labelClassName}
                  >
                    Motivación
                  </label>
                  <input
                    id="new-goal-motivation"
                    value={motivation}
                    onChange={(e) => setMotivation(e.target.value)}
                    maxLength={140}
                    className={inputClassName}
                    placeholder="¿Por qué quieres lograr esto?"
                  />
                </div>
              </div>
            </details>

            <div className={ctaRowClassName}>
              <Button
                type="submit"
                size="lg"
                className={ctaClassName}
                data-autofocus
                disabled={insertMut.isPending}
              >
                {insertMut.isPending ? "Guardando…" : "Crear meta"}
              </Button>
            </div>
          </section>
        </div>
        </div>
      </form>

      <aside
        aria-label="Bloomy te acompaña"
        className="order-1 flex min-w-0 flex-col items-center justify-between gap-[clamp(0.8125rem,0.6rem+0.8vw,1.3125rem)] rounded-[clamp(1.3125rem,1rem+1.2vw,2.125rem)] border border-[color:var(--bloomora-border)] bg-[linear-gradient(160deg,var(--bloomora-surface-1),var(--bloomora-surface-3))] p-[clamp(1.3125rem,1rem+1.2vw,2.125rem)] shadow-[var(--bloomora-card-shadow)] [flex:1_1_17rem]"
      >
        <div className="flex w-full flex-wrap items-center justify-center gap-[0.8125rem]">
          <span
            aria-hidden
            className="grid size-[clamp(5.5rem,14vw,11rem)] shrink-0 place-items-center rounded-full border border-dashed border-[color:var(--bloomora-border-strong)] bg-[radial-gradient(circle,var(--bloomora-surface-1),var(--bloomora-surface-3))]"
          >
            <img
              src={bunnyThink1xWebp}
              srcSet={`${bunnyThink1xWebp} 1x, ${bunnyThink2xWebp} 2x`}
              alt=""
              width={168}
              height={168}
              decoding="async"
              className="size-[84%] object-contain"
            />
          </span>
          <div className="text-center [flex:1_1_9rem]">
            <p className="text-[1.3125rem] font-bold leading-tight text-bloomora-deep">
              Bloomy te acompaña
            </p>
          </div>
        </div>
        <div className="flex w-full items-center gap-[0.8125rem] rounded-[1.3125rem] border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] p-[0.8125rem] shadow-[var(--bloomora-card-shadow)]">
          <span
            aria-hidden
            className="grid size-11 shrink-0 place-items-center rounded-[0.8125rem] bg-[color:var(--bloomora-surface-3)] text-[color:var(--bloomora-accent)]"
          >
            <GoalLineIcon name={goalIcon} className="size-[1.625rem]" />
          </span>
          <div className="min-w-0 flex-1">
            <p
              className={cn(
                "truncate text-[0.9375rem] font-bold",
                cleanTitle
                  ? "text-bloomora-deep"
                  : "text-[color:var(--bloomora-text-subtle)]",
              )}
            >
              {cleanTitle || "Tu meta aparecerá aquí"}
            </p>
            <p className="text-xs font-semibold text-[color:var(--bloomora-text-muted)]">
              {shownCategoria ?? "Vista previa"}
            </p>
            <div className="mt-[0.375rem] h-[0.375rem] overflow-hidden rounded-full bg-[color:var(--bloomora-surface-3)]">
              <span className="block h-full w-[8%] rounded-full bg-[linear-gradient(90deg,var(--bloomora-progress-from),var(--bloomora-progress-to))]" />
            </div>
          </div>
        </div>
        <div className="w-full rounded-[1.3125rem] border border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)] px-[1.3125rem] py-[0.8125rem]">
          <p className="text-xs font-bold uppercase tracking-[0.08em] text-[color:var(--bloomora-text-muted)]">
            El camino
          </p>
          <ol className="mt-2 flex flex-col gap-2">
            {STEP_TITLES.map((stepTitle, i) => {
              const n = i + 1;
              const current = step === n;
              const done = step > n;
              return (
                <li
                  key={stepTitle}
                  aria-current={current ? "step" : undefined}
                  className={cn(
                    "flex items-center gap-[0.8125rem] text-sm font-bold",
                    current
                      ? "text-bloomora-deep"
                      : done
                        ? "text-[color:var(--bloomora-accent)]"
                        : "text-[color:var(--bloomora-text-muted)]",
                  )}
                >
                  <span
                    aria-hidden
                    className={cn(
                      "grid size-7 shrink-0 place-items-center rounded-full border text-xs font-bold",
                      current
                        ? "border-transparent bg-[linear-gradient(135deg,var(--bloomora-btn-from),var(--bloomora-btn-to))] text-[color:var(--bloomora-on-accent)] shadow-[var(--bloomora-btn-shadow)]"
                        : done
                          ? "border-[color:var(--bloomora-accent)] text-[color:var(--bloomora-accent)]"
                          : "border-[color:var(--bloomora-border)] bg-[color:var(--bloomora-surface-1)]",
                    )}
                  >
                    {done ? (
                      <GoalLineIcon name="check" className="size-[0.875rem]" />
                    ) : (
                      n
                    )}
                  </span>
                  {stepTitle}
                </li>
              );
            })}
          </ol>
        </div>
      </aside>
      </div>
    </div>
  );
}
