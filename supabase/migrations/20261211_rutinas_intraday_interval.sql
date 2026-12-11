-- Bloomora · Rutinas: frequency 'intraday' + interval_min (30|120|240|480)
-- Applied manually in Supabase SQL Editor before frontend deploy.

begin;
set local lock_timeout = '5s';

alter table public.recurring_activities
  add column if not exists interval_min smallint;

alter table public.recurring_activities
  drop constraint if exists ra_frequency_valid;
alter table public.recurring_activities
  add constraint ra_frequency_valid
  check (frequency in ('weekly', 'biweekly', 'monthly', 'intraday'));

alter table public.recurring_activities
  drop constraint if exists ra_interval_min_valid;
alter table public.recurring_activities
  add constraint ra_interval_min_valid
  check (
    interval_min is null
    or interval_min in (30, 120, 240, 480)
  );

alter table public.recurring_activities
  drop constraint if exists ra_shape_valid;
alter table public.recurring_activities
  add constraint ra_shape_valid
  check (
    (frequency = 'weekly'
      and interval_min is null
      and (is_flexible or cardinality(weekdays) >= 1))
    or (frequency = 'biweekly'
      and interval_min is null
      and not is_flexible
      and cardinality(weekdays) >= 1)
    or (frequency = 'monthly'
      and interval_min is null
      and (is_flexible or month_day is not null))
    or (frequency = 'intraday'
      and not is_flexible
      and interval_min is not null
      and month_day is null)
  );

create or replace function public.rutinas_occurs_on(a public.recurring_activities, d date)
returns boolean
language sql
stable
set search_path = public, pg_temp
as $$
  select a.is_active
    and not a.is_flexible
    and d >= a.starts_on
    and (a.ends_on is null or d <= a.ends_on)
    and case a.frequency
      when 'weekly' then extract(isodow from d)::smallint = any(a.weekdays)
      when 'biweekly' then extract(isodow from d)::smallint = any(a.weekdays)
        and (((d - (extract(isodow from d)::int - 1))
             - (a.starts_on - (extract(isodow from a.starts_on)::int - 1))) / 7) % 2 = 0
      when 'monthly' then extract(day from d)::int = least(
        a.month_day::int,
        extract(day from (date_trunc('month', d) + interval '1 month - 1 day'))::int)
      when 'intraday' then true
      else false
    end
$$;

-- Push enqueue (intraday slots) lives in the SQL already run in the editor.
-- Keep this migration focused on schema + occurs_on for repo history.

revoke all on function public.rutinas_occurs_on(public.recurring_activities, date)
  from public, anon, authenticated;

commit;
