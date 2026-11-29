-- Bloomora · marcar un día de meta en una sola llamada.
-- Idempotente y no destructivo: no borra marcas ni metas existentes.
--
-- Cómo aplicarla (el CLI de Supabase no está cableado en este repo):
--   1. Supabase → SQL Editor → New query.
--   2. Pegar este archivo completo y ejecutar (Run).
--   3. Project Settings → API → Reload schema (o esperar ~1 min).
--   4. Verificar índices en Database → Indexes:
--        ix_goals_user_cedula_sort_id
--        ix_goal_day_marks_user_cedula_year_month
--      CREATE INDEX IF NOT EXISTS no avisa si ya existían con otro nombre;
--      si el plan de `goals` / `goal_day_marks` sigue haciendo seq scan, créalos a mano.
--
-- Seguridad: SECURITY DEFINER (igual que set_profile_password).
-- El cliente entra como `anon` y no hay auth.uid(). Las políticas de goals y
-- goal_day_marks son `using (true) with check (true)`, así que RLS no ata la
-- fila a la sesión. La autorización es el filtro
--   goals.user_cedula = btrim(p_user_cedula)
-- dentro de la función. search_path fijo a public.
-- EXECUTE revocado de PUBLIC y concedido solo a anon y authenticated.
-- (INVOKER también funcionaría hoy porque RLS está abierto, pero no sería
-- un límite si más adelante se cierra el acceso directo a las tablas.)

-- ---------------------------------------------------------------------------
-- Fecha calendario válida a partir de year_month + day. NULL si no existe
-- (p. ej. 31 de febrero). No se expone al cliente.
-- ---------------------------------------------------------------------------
create or replace function public.goal_mark_date(p_year_month text, p_day integer)
returns date
language sql
immutable
as $$
  select case
    when p_year_month ~ '^[0-9]{4}-[0-9]{2}$'
      and p_day between 1 and 31
      and p_day <= (
        extract(
          day from (
            date_trunc('month', to_date(p_year_month || '-01', 'YYYY-MM-DD'))
            + interval '1 month - 1 day'
          )
        )
      )::integer
    then to_date(p_year_month || '-' || lpad(p_day::text, 2, '0'), 'YYYY-MM-DD')
    else null
  end;
$$;

revoke all on function public.goal_mark_date(text, integer) from public;
revoke all on function public.goal_mark_date(text, integer) from anon, authenticated;

-- ---------------------------------------------------------------------------
-- Agregados de todas las marcas (racha y total) sin traer cada fila al cliente.
-- Racha: días seguidos terminando hoy, o ayer si hoy no está marcado.
-- Zona: America/Bogota.
-- ---------------------------------------------------------------------------
create or replace function public.goal_day_mark_stats(p_user_cedula text)
returns table (
  goal_id bigint,
  total_days integer,
  current_streak integer
)
language sql
stable
security definer
set search_path = public
as $$
  with ced as (
    select btrim(coalesce(p_user_cedula, '')) as c
  ),
  valid as (
    select m.goal_id, public.goal_mark_date(m.year_month, m.day::integer) as d
    from public.goal_day_marks m
    cross join ced
    where ced.c <> ''
      and m.user_cedula = ced.c
  ),
  days as (
    select goal_id, d
    from valid
    where d is not null
  ),
  totals as (
    select days.goal_id, count(*)::integer as total_days
    from days
    group by days.goal_id
  ),
  today as (
    select (timezone('America/Bogota', now()))::date as t
  ),
  islands as (
    select
      sequenced.goal_id,
      max(sequenced.d) as end_d,
      count(*)::integer as len
    from (
      select
        days.goal_id,
        days.d,
        days.d - (row_number() over (
          partition by days.goal_id
          order by days.d
        ))::integer as grp
      from days
    ) sequenced
    group by sequenced.goal_id, sequenced.grp
  )
  select
    totals.goal_id,
    totals.total_days,
    coalesce(cur.len, prev.len, 0)::integer as current_streak
  from totals
  cross join today
  left join islands cur
    on cur.goal_id = totals.goal_id
   and cur.end_d = today.t
  left join islands prev
    on prev.goal_id = totals.goal_id
   and prev.end_d = today.t - 1;
$$;

comment on function public.goal_day_mark_stats(text) is
  'Total de días marcados y racha actual por meta (America/Bogota), filtrado por cédula.';

-- ---------------------------------------------------------------------------
-- set_goal_day_mark: valida, insert/delete idempotente y recalcula la meta.
-- p_done true  → insert ... on conflict do nothing (solo hoy o ayer).
-- p_done false → delete de ese día (idempotente). No exige hoy/ayer:
--                el toggle antiguo borraba sin ese filtro; la UI solo envía
--                hoy o ayer. Sí rechaza futuro y días anteriores al inicio.
-- ---------------------------------------------------------------------------
create or replace function public.set_goal_day_mark(
  p_goal_id bigint,
  p_user_cedula text,
  p_date date,
  p_done boolean
)
returns jsonb
language plpgsql
security definer
set search_path = public
as $$
declare
  v_cedula text := btrim(coalesce(p_user_cedula, ''));
  v_today date := (timezone('America/Bogota', now()))::date;
  v_goal public.goals%rowtype;
  v_min date;
  v_ym text;
  v_day integer;
  v_current_ym text;
  v_progreso integer;
  v_objetivo numeric;
  v_percent numeric;
  v_unit text;
  v_label text;
  v_status text;
  v_goal_json jsonb;
  v_days jsonb;
  v_total integer;
  v_streak integer;
  v_anchor date;
begin
  if v_cedula = '' then
    raise exception 'Cédula requerida.';
  end if;
  if p_goal_id is null then
    raise exception 'Meta no encontrada para esta cédula.';
  end if;
  if p_date is null then
    raise exception 'Fecha inválida para el día marcado.';
  end if;
  if p_done is null then
    raise exception 'Indica si el día queda marcado o no.';
  end if;

  if p_date > v_today then
    raise exception 'No puedes marcar días futuros.';
  end if;

  select *
  into v_goal
  from public.goals g
  where g.id = p_goal_id
    and g.user_cedula = v_cedula
  for update;

  if not found then
    raise exception 'Meta no encontrada para esta cédula.';
  end if;

  v_min := coalesce(
    v_goal.start_date,
    (v_goal.created_at at time zone 'America/Bogota')::date
  );
  if v_min is not null and p_date < v_min then
    raise exception 'No puedes marcar días anteriores a la fecha de creación de la meta.';
  end if;

  if p_done and p_date < v_today - 1 then
    raise exception 'Solo puedes marcar hoy o ayer.';
  end if;

  v_ym := to_char(p_date, 'YYYY-MM');
  v_day := extract(day from p_date)::integer;

  if p_done then
    insert into public.goal_day_marks (goal_id, user_cedula, year_month, day)
    values (p_goal_id, v_cedula, v_ym, v_day)
    on conflict (goal_id, year_month, day) do nothing;
  else
    delete from public.goal_day_marks m
    where m.goal_id = p_goal_id
      and m.user_cedula = v_cedula
      and m.year_month = v_ym
      and m.day = v_day;
  end if;

  -- Progreso del mes en curso (Bogotá), igual que el sync anterior del cliente.
  v_current_ym := to_char(v_today, 'YYYY-MM');
  select count(*)::integer
  into v_progreso
  from public.goal_day_marks m
  where m.goal_id = p_goal_id
    and m.user_cedula = v_cedula
    and m.year_month = v_current_ym;

  v_objetivo := case
    when v_goal.target_value is not null and v_goal.target_value > 0 then v_goal.target_value
    when v_goal.goal_type = 'habit' then 30
    else 100
  end;
  v_percent := case
    when v_objetivo > 0 then least(100, round((v_progreso / v_objetivo) * 100))
    else 0
  end;
  v_unit := coalesce(nullif(btrim(v_goal.unit), ''), 'dias');
  v_label := v_progreso::text || ' / ' || trim(to_char(v_objetivo, 'FM999999990.##')) || ' ' || v_unit;
  v_status := case
    when v_progreso >= v_objetivo then 'completed'
    else 'active'
  end;

  update public.goals g
  set
    current_value = v_progreso,
    percent_display = v_percent,
    progress_label = v_label,
    status = v_status
  where g.id = p_goal_id
    and g.user_cedula = v_cedula
  returning * into v_goal;

  v_goal_json := to_jsonb(v_goal);

  select coalesce(jsonb_agg(m.day order by m.day), '[]'::jsonb)
  into v_days
  from public.goal_day_marks m
  where m.goal_id = p_goal_id
    and m.user_cedula = v_cedula
    and m.year_month = v_ym;

  select count(*)::integer
  into v_total
  from public.goal_day_marks m
  where m.goal_id = p_goal_id
    and m.user_cedula = v_cedula
    and public.goal_mark_date(m.year_month, m.day::integer) is not null;

  v_anchor := v_today;
  if not exists (
    select 1
    from public.goal_day_marks m
    where m.goal_id = p_goal_id
      and m.user_cedula = v_cedula
      and m.year_month = to_char(v_anchor, 'YYYY-MM')
      and m.day = extract(day from v_anchor)::integer
  ) then
    v_anchor := v_today - 1;
  end if;

  v_streak := 0;
  while v_streak < 5000 and exists (
    select 1
    from public.goal_day_marks m
    where m.goal_id = p_goal_id
      and m.user_cedula = v_cedula
      and m.year_month = to_char(v_anchor, 'YYYY-MM')
      and m.day = extract(day from v_anchor)::integer
  ) loop
    v_streak := v_streak + 1;
    v_anchor := v_anchor - 1;
  end loop;

  return jsonb_build_object(
    'goal', v_goal_json,
    'year_month', v_ym,
    'days', v_days,
    'total_days', coalesce(v_total, 0),
    'current_streak', coalesce(v_streak, 0)
  );
end;
$$;

comment on function public.set_goal_day_mark(bigint, text, date, boolean) is
  'Marca o desmarca un día (idempotente). Valida cédula y fecha en America/Bogota. Devuelve la meta, los días del mes y agregados.';

-- Varias metas del mismo día (agenda → meta) en una sola llamada.
-- Si una meta rechaza la fecha, las demás siguen; el error no revierte las ya aplicadas.
create or replace function public.set_goal_day_marks_bulk(
  p_goal_ids bigint[],
  p_user_cedula text,
  p_date date,
  p_done boolean
)
returns jsonb
language plpgsql
security definer
set search_path = public
as $$
declare
  v_id bigint;
  v_one jsonb;
  v_results jsonb := '[]'::jsonb;
begin
  if p_goal_ids is null then
    return v_results;
  end if;

  foreach v_id in array p_goal_ids loop
    begin
      v_one := public.set_goal_day_mark(v_id, p_user_cedula, p_date, p_done);
      v_results := v_results || jsonb_build_array(v_one);
    exception
      when others then
        null;
    end;
  end loop;

  return v_results;
end;
$$;

comment on function public.set_goal_day_marks_bulk(bigint[], text, date, boolean) is
  'set_goal_day_mark para varias metas del mismo día. Omite las que no pasan la validación.';

revoke all on function public.goal_day_mark_stats(text) from public;
revoke all on function public.set_goal_day_mark(bigint, text, date, boolean) from public;
revoke all on function public.set_goal_day_marks_bulk(bigint[], text, date, boolean) from public;

grant execute on function public.goal_day_mark_stats(text) to anon, authenticated;
grant execute on function public.set_goal_day_mark(bigint, text, date, boolean) to anon, authenticated;
grant execute on function public.set_goal_day_marks_bulk(bigint[], text, date, boolean) to anon, authenticated;

-- Verificar en la base real tras aplicar (nombres nuevos; IF NOT EXISTS).
-- goals: listado por cédula ordenado por sort_order, id.
-- goal_day_marks: historial reciente por cédula y mes (year_month es text YYYY-MM).
create index if not exists ix_goals_user_cedula_sort_id
  on public.goals (user_cedula, sort_order, id);

create index if not exists ix_goal_day_marks_user_cedula_year_month
  on public.goal_day_marks (user_cedula, year_month);
