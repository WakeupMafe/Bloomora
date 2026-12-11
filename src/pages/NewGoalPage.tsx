import { type FormEvent, useMemo, useState } from "react";
import { useNavigate, useSearchParams } from "react-router-dom";
import { Button } from "@/components/ui/Button";
import { useBloomoraToast } from "@/contexts/BloomoraToastContext";
import { useUserPhone } from "@/contexts/UserPhoneContext";
import { addDaysYmd, bogotaYmd } from "@/features/goals/goalProgress";
import { GoalReminderEditor } from "@/features/goals/GoalReminderEditor";
import {
  getDefaultTrackerColorId,
  getTrackerSwatch,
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

type GoalTypeOption =
  | "habit_daily"
  | "weekly_frequency"
  | "target_quantity"
  | "time_accumulated";

const TYPE_OPTIONS: {
  id: GoalTypeOption;
  title: string;
  howTo: string;
  emoji: string;
}[] = [
  {
    id: "habit_daily",
    title: "Hábito diario",
    howTo: "Marcarás un ✓ cada día que lo hagas.",
    emoji: "🔁",
  },
  {
    id: "weekly_frequency",
    title: "Veces por semana",
    howTo: "Eliges cuántas veces por semana y marcas cada vez.",
    emoji: "📅",
  },
  {
    id: "target_quantity",
    title: "Meta con cantidad",
    howTo: "Registrarás cuánto avanzas: páginas, $, kg…",
    emoji: "🎯",
  },
  {
    id: "time_accumulated",
    title: "Tiempo acumulado",
    howTo: "Registrarás las horas que le dedicas.",
    emoji: "⏱️",
  },
];

const ICON_OPTIONS = [
  "🌸",
  "🔥",
  "💪",
  "📚",
  "💧",
  "🧠",
  "🥦",
  "🏋️",
  "🏃",
  "🧘",
  "💰",
  "✍️",
] as const;

type GoalIcon = (typeof ICON_OPTIONS)[number];

const ICON_LABELS: Record<GoalIcon, string> = {
  "🌸": "Flor",
  "🔥": "Fuego",
  "💪": "Fuerza",
  "📚": "Libros",
  "💧": "Agua",
  "🧠": "Mente",
  "🥦": "Comida sana",
  "🏋️": "Pesas",
  "🏃": "Correr",
  "🧘": "Meditar",
  "💰": "Dinero",
  "✍️": "Escribir",
};

type Suggestion = {
  title: string;
  icon: GoalIcon;
  type: GoalTypeOption;
  value: string;
  unit?: string;
};

const SUGGESTIONS: Suggestion[] = [
  { title: "Tomar agua", icon: "💧", type: "habit_daily", value: "30" },
  {
    title: "Leer",
    icon: "📚",
    type: "target_quantity",
    value: "200",
    unit: "páginas",
  },
  { title: "Ejercicio", icon: "💪", type: "weekly_frequency", value: "3" },
  { title: "Meditar", icon: "🧘", type: "habit_daily", value: "21" },
];

const DAY_SUGGESTIONS = [7, 21, 30, 66];
const WEEK_SUGGESTIONS = [2, 3, 4, 5];
const QUANTITY_SUGGESTIONS = [50, 100, 200, 500];
const HOUR_SUGGESTIONS = [10, 20, 50, 100];
const UNIT_SUGGESTIONS = ["páginas", "$", "kg", "km", "pasos"];
const WEEK_LABELS = ["L", "M", "M", "J", "V", "S", "D"];
const MAX_TITLE = 60;

const inputClassName =
  "bloomora-form-input bloomora-new-goal-input mt-1.5 w-full min-h-11 rounded-pill border border-bloomora-line/50 px-4 py-2.5 text-sm font-semibold text-bloomora-deep outline-none ring-bloomora-lilac/25 focus:ring-2";

const stepperInputClassName =
  "bloomora-form-input min-h-11 w-full min-w-0 flex-1 rounded-pill border border-bloomora-line/50 px-3 py-2.5 text-center text-base font-semibold tabular-nums text-bloomora-deep outline-none ring-bloomora-lilac/25 focus:ring-2";

const stepButtonClassName =
  "grid size-11 shrink-0 place-items-center rounded-full bg-bloomora-lavender-50 text-xl font-bold text-bloomora-deep ring-1 ring-bloomora-line/45 transition hover:bg-bloomora-blush focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-bloomora-violet";

const sectionTitleClassName =
  "flex items-center gap-2 text-base font-bold text-bloomora-deep";

const labelClassName = "text-xs font-semibold text-bloomora-text-muted";

const errorClassName =
  "mt-1.5 text-xs font-semibold text-[color:var(--bloomora-danger-fg)]";

function chipClassName(active: boolean) {
  return cn(
    "inline-flex min-h-11 items-center rounded-full px-4 text-sm font-semibold ring-1 transition focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-bloomora-violet",
    active
      ? "bg-bloomora-lavender-50 text-bloomora-deep ring-bloomora-lilac/70"
      : "bg-bloomora-white text-bloomora-violet ring-bloomora-line/45 hover:bg-bloomora-blush/45",
  );
}

function StepBadge({ n }: { n: number }) {
  return (
    <span
      className="grid size-7 shrink-0 place-items-center rounded-full bg-bloomora-lavender-50 text-xs font-bold text-bloomora-violet ring-1 ring-bloomora-lilac/45"
      aria-hidden
    >
      {n}
    </span>
  );
}

function resolvePrefillIcon(raw: string | null): GoalIcon {
  if (raw && (ICON_OPTIONS as readonly string[]).includes(raw)) {
    return raw as GoalIcon;
  }
  return "🌸";
}

function parseAmount(raw: string): number {
  return Number(raw.trim().replace(",", "."));
}

function amountText(raw: string): string {
  const n = parseAmount(raw);
  return Number.isFinite(n) && n > 0 ? String(n) : "…";
}

type NumberStepperProps = {
  id: string;
  label: string;
  value: string;
  onChange: (value: string) => void;
  min?: number;
  max?: number;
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
  suffix,
  suggestions,
  error,
}: NumberStepperProps) {
  const current = parseAmount(value);
  const errorId = `${id}-error`;
  const bump = (delta: number) => {
    const base = Number.isFinite(current) ? current : min;
    let next = Math.round(base + delta);
    if (next < min) next = min;
    if (max != null && next > max) next = max;
    onChange(String(next));
  };
  return (
    <div>
      <label htmlFor={id} className={labelClassName}>
        {label}
      </label>
      <div className="mt-1.5 flex items-center gap-2">
        <button
          type="button"
          onClick={() => bump(-1)}
          className={stepButtonClassName}
          aria-label={`Restar 1 a: ${label}`}
        >
          −
        </button>
        <input
          id={id}
          type="number"
          inputMode="decimal"
          min={min}
          max={max}
          step="any"
          value={value}
          onChange={(e) => onChange(e.target.value)}
          aria-invalid={error ? true : undefined}
          aria-describedby={error ? errorId : undefined}
          className={stepperInputClassName}
        />
        <button
          type="button"
          onClick={() => bump(1)}
          className={stepButtonClassName}
          aria-label={`Sumar 1 a: ${label}`}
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

  const prefill = useMemo(() => {
    const titleParam = searchParams.get("title")?.trim() ?? "";
    const iconParam = searchParams.get("icon");
    return {
      title: titleParam,
      icon: resolvePrefillIcon(iconParam),
    };
  }, [searchParams]);

  const today = useMemo(() => bogotaYmd(), []);
  const minStart = addDaysYmd(today, -30);
  const maxStart = addDaysYmd(today, 365);

  const [title, setTitle] = useState(prefill.title);
  const [icon, setIcon] = useState<GoalIcon>(prefill.icon);
  const [goalType, setGoalType] = useState<GoalTypeOption>("habit_daily");
  const [durationDays, setDurationDays] = useState("30");
  const [timesPerWeek, setTimesPerWeek] = useState("3");
  const [targetTotal, setTargetTotal] = useState("100");
  const [targetUnit, setTargetUnit] = useState("páginas");
  const [targetHours, setTargetHours] = useState("20");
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
  const [titleTouched, setTitleTouched] = useState(false);
  const [submitted, setSubmitted] = useState(false);
  const [detailsOpen, setDetailsOpen] = useState(false);

  const cleanTitle = title.trim();
  const unitLabel = targetUnit.trim();
  const selectedType =
    TYPE_OPTIONS.find((opt) => opt.id === goalType) ?? TYPE_OPTIONS[0];
  const swatch = getTrackerSwatch(trackerColorId, "lavender");

  const todayIndex = useMemo(() => {
    const [y, m, d] = today.split("-").map(Number);
    return (new Date(Date.UTC(y, m - 1, d)).getUTCDay() + 6) % 7;
  }, [today]);

  const errors = useMemo(() => {
    const e: {
      title?: string;
      amount?: string;
      unit?: string;
      start?: string;
    } = {};
    if (!cleanTitle) e.title = "Escribe el nombre de tu meta.";
    else if (cleanTitle.length > MAX_TITLE)
      e.title = `Usa máximo ${MAX_TITLE} caracteres.`;
    if (goalType === "habit_daily") {
      const d = parseAmount(durationDays);
      if (!Number.isInteger(d) || d < 1)
        e.amount = "Escribe un número entero de días mayor que 0.";
      else if (d > 3650) e.amount = "Máximo 3650 días.";
    } else if (goalType === "weekly_frequency") {
      const w = parseAmount(timesPerWeek);
      if (!Number.isInteger(w) || w < 1 || w > 7)
        e.amount = "Elige entre 1 y 7 veces por semana.";
    } else if (goalType === "target_quantity") {
      const q = parseAmount(targetTotal);
      if (!Number.isFinite(q) || q <= 0)
        e.amount = "La cantidad debe ser mayor que 0.";
      if (!unitLabel) e.unit = "Escribe la unidad: páginas, $, kg…";
    } else {
      const h = parseAmount(targetHours);
      if (!Number.isFinite(h) || h <= 0)
        e.amount = "Las horas deben ser mayores que 0.";
    }
    if (!/^\d{4}-\d{2}-\d{2}$/.test(startDate))
      e.start = "Elige una fecha de inicio.";
    else if (startDate < minStart || startDate > maxStart)
      e.start = "Elige una fecha entre hace 30 días y dentro de un año.";
    return e;
  }, [
    cleanTitle,
    goalType,
    durationDays,
    timesPerWeek,
    targetTotal,
    unitLabel,
    targetHours,
    startDate,
    minStart,
    maxStart,
  ]);

  const hasErrors = Object.keys(errors).length > 0;
  const showTitleError = (titleTouched || submitted) && !!errors.title;

  const previewLabel =
    goalType === "habit_daily"
      ? `0 de ${amountText(durationDays)} días`
      : goalType === "weekly_frequency"
        ? `0 de ${amountText(timesPerWeek)} esta semana`
        : goalType === "target_quantity"
          ? `0 de ${amountText(targetTotal)} ${unitLabel || "unidades"}`
          : `0 de ${amountText(targetHours)} horas`;

  const applySuggestion = (s: Suggestion) => {
    setTitle(s.title);
    setIcon(s.icon);
    setGoalType(s.type);
    if (s.type === "habit_daily") setDurationDays(s.value);
    else if (s.type === "weekly_frequency") setTimesPerWeek(s.value);
    else if (s.type === "target_quantity") {
      setTargetTotal(s.value);
      if (s.unit) setTargetUnit(s.unit);
    } else setTargetHours(s.value);
  };

  const handleSubmit = (e: FormEvent) => {
    e.preventDefault();
    if (!isPro && existingGoals.length >= FREE_LIMITS.goals) {
      openPaywall("goals");
      return;
    }
    setSubmitted(true);
    if (errors.start) setDetailsOpen(true);
    if (hasErrors || insertMut.isPending) return;

    let variant = "days";
    let goal_type = "habit";
    let target_value = 0;
    let unit: string | null = null;
    let frequency: string | null = null;
    let end_date: string | null = null;
    let progress_label = "";

    if (goalType === "habit_daily") {
      const days = parseAmount(durationDays);
      target_value = days;
      frequency = "daily";
      end_date = addDaysYmd(startDate, days - 1);
      progress_label = `0 de ${days} días`;
    } else if (goalType === "weekly_frequency") {
      const weekly = parseAmount(timesPerWeek);
      target_value = weekly;
      frequency = `weekly:${weekly}`;
      progress_label = `0 de ${weekly} esta semana`;
    } else if (goalType === "target_quantity") {
      const total = parseAmount(targetTotal);
      variant = "bar";
      goal_type = "target";
      target_value = total;
      unit = unitLabel;
      progress_label = `0 de ${total} ${unitLabel}`;
    } else {
      const hours = parseAmount(targetHours);
      variant = "bar";
      goal_type = "target";
      target_value = hours;
      unit = "horas";
      progress_label = `0 de ${hours} horas`;
    }

    insertMut.mutate(
      {
        title: cleanTitle,
        icon,
        description: motivation.trim() || null,
        variant,
        accent: "lavender",
        tracker_color_id: trackerColorId,
        progress_label,
        percent_display: 0,
        goal_type,
        target_value,
        current_value: 0,
        unit,
        frequency,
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
      },
      {
        onSuccess: (goalId) => {
          showToast("¡Meta creada! 🌸");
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

  return (
    <div className="bloomora-new-goal-page app-shell-padding app-content-fluid mx-auto flex min-h-dvh flex-col gap-6 bg-transparent pb-16 min-[1024px]:w-full min-[1024px]:max-w-none min-[1024px]:px-0">
      <header className="min-[1024px]:px-[10%]">
        <h1 className="app-fluid-title font-bold text-bloomora-deep">
          Nueva meta
        </h1>
      </header>

      <form
        noValidate
        onSubmit={handleSubmit}
        className="bloomora-new-goal-card app-principal-card flex flex-col gap-7 bg-bloomora-white/95 shadow-bloomora-card ring-1 ring-bloomora-line/50 min-[1024px]:mx-auto min-[1024px]:w-[80%] min-[1024px]:min-w-[80%] min-[1024px]:max-w-none min-[1024px]:!bg-transparent min-[1024px]:!shadow-none min-[1024px]:ring-0"
      >
        <section
          aria-labelledby="new-goal-step-1"
          className="flex flex-col gap-4"
        >
          <h2 id="new-goal-step-1" className={sectionTitleClassName}>
            <StepBadge n={1} />
            ¿Qué quieres lograr?
          </h2>

          <div>
            <label htmlFor="new-goal-title" className={labelClassName}>
              Nombre de tu meta
            </label>
            <input
              id="new-goal-title"
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              onBlur={() => setTitleTouched(true)}
              autoComplete="off"
              aria-invalid={showTitleError ? true : undefined}
              aria-describedby={
                showTitleError ? "new-goal-title-error" : undefined
              }
              className={inputClassName}
              placeholder="Ej: Tomar agua"
            />
            {showTitleError ? (
              <p id="new-goal-title-error" className={errorClassName}>
                {errors.title}
              </p>
            ) : null}
          </div>

          <div
            className="flex flex-wrap gap-2"
            role="group"
            aria-label="Ideas rápidas"
          >
            {SUGGESTIONS.map((s) => (
              <button
                key={s.title}
                type="button"
                onClick={() => applySuggestion(s)}
                className={chipClassName(cleanTitle === s.title)}
              >
                <span className="mr-1.5" aria-hidden>
                  {s.icon}
                </span>
                {s.title}
              </button>
            ))}
          </div>

          <fieldset className="m-0 min-w-0 border-0 p-0">
            <legend className={labelClassName}>Elige un ícono</legend>
            <div
              role="radiogroup"
              aria-label="Ícono de la meta"
              className="mt-2 grid grid-cols-[repeat(auto-fill,minmax(2.75rem,1fr))] gap-2"
            >
              {ICON_OPTIONS.map((emoji) => (
                <label key={emoji} className="relative grid place-items-center">
                  <input
                    type="radio"
                    name="goal-icon"
                    value={emoji}
                    checked={icon === emoji}
                    onChange={() => setIcon(emoji)}
                    className="peer sr-only"
                  />
                  <span
                    aria-hidden
                    className="grid size-11 cursor-pointer place-items-center rounded-[0.875rem] bg-bloomora-white text-[1.375rem] ring-1 ring-bloomora-line/45 transition peer-checked:bg-bloomora-lavender-50 peer-checked:ring-2 peer-checked:ring-bloomora-lilac peer-focus-visible:outline peer-focus-visible:outline-2 peer-focus-visible:outline-offset-2 peer-focus-visible:outline-bloomora-violet"
                  >
                    {emoji}
                  </span>
                  <span className="sr-only">{ICON_LABELS[emoji]}</span>
                </label>
              ))}
            </div>
          </fieldset>
        </section>

        <section
          aria-labelledby="new-goal-step-2"
          className="flex flex-col gap-4"
        >
          <h2 id="new-goal-step-2" className={sectionTitleClassName}>
            <StepBadge n={2} />
            ¿Cómo lo vas a medir?
          </h2>

          <div
            role="radiogroup"
            aria-labelledby="new-goal-step-2"
            className="grid grid-cols-1 gap-2.5 min-[600px]:grid-cols-2"
          >
            {TYPE_OPTIONS.map((opt) => {
              const selected = goalType === opt.id;
              return (
                <label
                  key={opt.id}
                  className={cn(
                    "bloomora-new-goal-type-btn flex min-h-11 cursor-pointer items-start gap-3 rounded-2xl border px-4 py-3 transition has-[:focus-visible]:outline has-[:focus-visible]:outline-2 has-[:focus-visible]:outline-offset-2 has-[:focus-visible]:outline-bloomora-violet",
                    selected
                      ? "border-bloomora-lilac/70 bg-bloomora-lavender-50/75"
                      : "border-bloomora-line/45 bg-bloomora-white/85 hover:bg-bloomora-blush/45",
                  )}
                >
                  <input
                    type="radio"
                    name="goal-type"
                    value={opt.id}
                    checked={selected}
                    onChange={() => setGoalType(opt.id)}
                    className="sr-only"
                  />
                  <span className="text-xl leading-none" aria-hidden>
                    {opt.emoji}
                  </span>
                  <span className="min-w-0">
                    <span className="bloomora-new-goal-type-title block text-sm font-semibold text-bloomora-deep">
                      {opt.title}
                    </span>
                    <span className="bloomora-new-goal-type-desc block text-xs text-bloomora-text-muted">
                      {opt.howTo}
                    </span>
                  </span>
                </label>
              );
            })}
          </div>

          {goalType === "habit_daily" ? (
            <NumberStepper
              id="new-goal-days"
              label="¿Durante cuántos días?"
              value={durationDays}
              onChange={setDurationDays}
              max={3650}
              suffix="días"
              suggestions={DAY_SUGGESTIONS}
              error={errors.amount}
            />
          ) : null}

          {goalType === "weekly_frequency" ? (
            <NumberStepper
              id="new-goal-weekly"
              label="¿Cuántas veces por semana?"
              value={timesPerWeek}
              onChange={setTimesPerWeek}
              max={7}
              suffix="por semana"
              suggestions={WEEK_SUGGESTIONS}
              error={errors.amount}
            />
          ) : null}

          {goalType === "target_quantity" ? (
            <>
              <NumberStepper
                id="new-goal-total"
                label="¿Cuánto quieres lograr en total?"
                value={targetTotal}
                onChange={setTargetTotal}
                suffix={unitLabel || undefined}
                suggestions={QUANTITY_SUGGESTIONS}
                error={errors.amount}
              />
              <div>
                <label htmlFor="new-goal-unit" className={labelClassName}>
                  Unidad
                </label>
                <input
                  id="new-goal-unit"
                  value={targetUnit}
                  onChange={(e) => setTargetUnit(e.target.value)}
                  aria-invalid={errors.unit ? true : undefined}
                  aria-describedby={
                    errors.unit ? "new-goal-unit-error" : undefined
                  }
                  className={inputClassName}
                  placeholder="páginas, $, kg…"
                />
                <div
                  className="mt-2 flex flex-wrap gap-2"
                  role="group"
                  aria-label="Unidades sugeridas"
                >
                  {UNIT_SUGGESTIONS.map((u) => (
                    <button
                      key={u}
                      type="button"
                      onClick={() => setTargetUnit(u)}
                      aria-pressed={unitLabel === u}
                      className={chipClassName(unitLabel === u)}
                    >
                      {u}
                    </button>
                  ))}
                </div>
                {errors.unit ? (
                  <p id="new-goal-unit-error" className={errorClassName}>
                    {errors.unit}
                  </p>
                ) : null}
              </div>
            </>
          ) : null}

          {goalType === "time_accumulated" ? (
            <NumberStepper
              id="new-goal-hours"
              label="¿Cuántas horas quieres acumular?"
              value={targetHours}
              onChange={setTargetHours}
              suffix="horas"
              suggestions={HOUR_SUGGESTIONS}
              error={errors.amount}
            />
          ) : null}
        </section>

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
          className="group rounded-2xl bg-bloomora-blush/30 ring-1 ring-bloomora-line/35"
        >
          <summary className="flex min-h-11 cursor-pointer list-none items-center gap-2 rounded-2xl px-4 py-3 text-base font-bold text-bloomora-deep focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-bloomora-violet [&::-webkit-details-marker]:hidden">
            <StepBadge n={3} />
            <span className="flex-1">Detalles opcionales</span>
            <span className="hidden text-xs font-semibold text-bloomora-text-muted min-[400px]:inline">
              Fecha, color y motivación
            </span>
            <span aria-hidden className="transition group-open:rotate-180">
              ▾
            </span>
          </summary>

          <div className="flex flex-col gap-5 px-4 pb-4">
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
                aria-invalid={errors.start ? true : undefined}
                aria-describedby={
                  errors.start
                    ? "new-goal-start-hint new-goal-start-error"
                    : "new-goal-start-hint"
                }
                className={inputClassName}
              />
              <p
                id="new-goal-start-hint"
                className="mt-1.5 text-xs text-bloomora-text-muted"
              >
                Podrás marcar avances desde esta fecha.
              </p>
              {errors.start ? (
                <p id="new-goal-start-error" className={errorClassName}>
                  {errors.start}
                </p>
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
              <label htmlFor="new-goal-motivation" className={labelClassName}>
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

        <section
          aria-label="Vista previa de tu meta"
          className="bloomora-new-goal-preview rounded-2xl bg-bloomora-blush/45 p-4 ring-1 ring-bloomora-line/35"
        >
          <p className={labelClassName}>Así se verá en tu inicio ✨</p>
          <div className="mt-2 flex w-full min-w-0 items-center gap-3 rounded-2xl border border-[color:var(--bloomora-border)] bg-bloomora-white px-3 py-3">
            <span
              className="grid size-11 shrink-0 place-items-center rounded-[0.875rem] bg-bloomora-blush text-[1.375rem]"
              aria-hidden
            >
              {icon}
            </span>
            <div className="min-w-0 flex-1">
              <div className="flex min-w-0 items-baseline justify-between gap-2">
                <h3 className="truncate text-[0.9375rem] font-semibold leading-snug text-bloomora-deep">
                  {cleanTitle || "Tu meta"}
                </h3>
                <span className="shrink-0 text-[0.8125rem] font-semibold tabular-nums text-bloomora-violet">
                  {previewLabel}
                </span>
              </div>
              <div
                className="mt-2 h-2 overflow-hidden rounded-full bg-[color:var(--bloomora-surface-2)] ring-1 ring-[color:var(--bloomora-border)]"
                aria-hidden
              />
            </div>
          </div>
          <div
            className="mt-3 flex items-end justify-between gap-1"
            aria-hidden
          >
            {WEEK_LABELS.map((d, i) => (
              <div key={i} className="flex flex-col items-center gap-1">
                <span className="text-xs font-semibold text-bloomora-text-muted">
                  {d}
                </span>
                <span
                  className="size-7 rounded-full bg-bloomora-white ring-1 ring-bloomora-line/50"
                  style={
                    i === todayIndex
                      ? { boxShadow: `0 0 0 3px ${swatch.to}` }
                      : undefined
                  }
                />
              </div>
            ))}
          </div>
          <p className="mt-2 text-xs text-bloomora-text-muted">
            {selectedType.howTo}
          </p>
          {motivation.trim() ? (
            <p className="mt-1 text-xs italic text-bloomora-violet/85">
              “{motivation.trim()}”
            </p>
          ) : null}
        </section>

        <div className="sticky bottom-0 z-10 flex flex-col gap-2 bg-bloomora-white/95 pb-[max(0.75rem,env(safe-area-inset-bottom))] pt-3 backdrop-blur min-[600px]:static min-[600px]:bg-transparent min-[600px]:p-0 min-[600px]:backdrop-blur-none">
          {submitted && hasErrors ? (
            <p
              role="alert"
              className="text-center text-xs font-semibold text-[color:var(--bloomora-danger-fg)]"
            >
              Revisa lo marcado en rojo para continuar.
            </p>
          ) : null}
          <Button
            type="submit"
            size="lg"
            fullWidth
            disabled={insertMut.isPending}
          >
            {insertMut.isPending ? "Guardando…" : "Crear meta"}
          </Button>
        </div>
      </form>
    </div>
  );
}
