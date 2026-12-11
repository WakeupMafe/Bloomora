-- Bloomora · Web Push programado (modo simple: identidad = cedula, sin auth.uid()).
-- Ejecutar en SQL Editor de Supabase. Los secretos de Vault se crean aparte, a mano.

create extension if not exists pg_cron with schema pg_catalog;
create extension if not exists pg_net with schema extensions;

-- Tablas (RLS activo y SIN políticas: solo se accede por RPC o service_role)
create table if not exists public.push_subscriptions (
  id uuid primary key default gen_random_uuid(),
  cedula text not null,
  endpoint text not null unique,
  p256dh text not null,
  auth text not null,
  user_agent text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists push_subscriptions_cedula_idx on public.push_subscriptions (cedula);
alter table public.push_subscriptions enable row level security;
revoke all on public.push_subscriptions from anon, authenticated;

create table if not exists public.scheduled_notifications (
  id uuid primary key default gen_random_uuid(),
  cedula text not null,
  endpoint text not null references public.push_subscriptions (endpoint) on delete cascade,
  group_key text not null,
  send_at timestamptz not null,
  title text not null,
  body text not null default '',
  tag text not null default 'bloomora',
  url text not null default '/app',
  status text not null default 'pending'
    check (status in ('pending', 'sending', 'sent', 'failed', 'cancelled', 'expired')),
  error text,
  claimed_at timestamptz,
  sent_at timestamptz,
  created_at timestamptz not null default now()
);
create index if not exists scheduled_notifications_due_idx
  on public.scheduled_notifications (status, send_at);
create index if not exists scheduled_notifications_group_idx
  on public.scheduled_notifications (endpoint, group_key, status);
create index if not exists scheduled_notifications_created_idx
  on public.scheduled_notifications (created_at);
alter table public.scheduled_notifications enable row level security;
revoke all on public.scheduled_notifications from anon, authenticated;

-- RPC cliente: guardar suscripción del dispositivo
create or replace function public.push_subscription_upsert(
  p_cedula text,
  p_endpoint text,
  p_p256dh text,
  p_auth text,
  p_user_agent text default null
)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_cedula text := btrim(coalesce(p_cedula, ''));
begin
  if v_cedula = '' or coalesce(p_endpoint, '') = '' or coalesce(p_p256dh, '') = ''
     or coalesce(p_auth, '') = '' or p_endpoint !~ '^https://' or char_length(p_endpoint) > 1000 then
    raise exception 'PUSH_INVALIDO';
  end if;
  if not exists (select 1 from public.profiles where cedula = v_cedula) then
    raise exception 'PERFIL_NO_ENCONTRADO';
  end if;
  insert into public.push_subscriptions (cedula, endpoint, p256dh, auth, user_agent)
  values (v_cedula, p_endpoint, p_p256dh, p_auth, left(p_user_agent, 300))
  on conflict (endpoint) do update
    set cedula = excluded.cedula,
        p256dh = excluded.p256dh,
        auth = excluded.auth,
        user_agent = excluded.user_agent,
        updated_at = now();
end;
$$;

-- RPC cliente: reemplazar avisos pendientes de un grupo (tabata, pomodoro, agenda…)
-- p_items: [{send_at, title, body, tag, url}] máx. 200, dentro de las próximas 24 h
create or replace function public.push_schedule_replace(
  p_cedula text,
  p_endpoint text,
  p_group_key text,
  p_items jsonb
)
returns integer
language plpgsql
security definer
set search_path = public
as $$
declare
  v_cedula text := btrim(coalesce(p_cedula, ''));
  v_items jsonb := coalesce(p_items, '[]'::jsonb);
  v_count integer := 0;
begin
  if v_cedula = '' or coalesce(p_group_key, '') !~ '^[a-z0-9:_-]{1,64}$'
     or jsonb_typeof(v_items) <> 'array' or jsonb_array_length(v_items) > 200 then
    raise exception 'PUSH_INVALIDO';
  end if;
  if not exists (
    select 1 from public.push_subscriptions where endpoint = p_endpoint and cedula = v_cedula
  ) then
    raise exception 'PUSH_SIN_SUSCRIPCION';
  end if;

  update public.scheduled_notifications
  set status = 'cancelled'
  where endpoint = p_endpoint and group_key = p_group_key and status in ('pending', 'sending');

  insert into public.scheduled_notifications (cedula, endpoint, group_key, send_at, title, body, tag, url)
  select
    v_cedula,
    p_endpoint,
    p_group_key,
    (e->>'send_at')::timestamptz,
    left(coalesce(nullif(e->>'title', ''), 'Bloomora'), 120),
    left(coalesce(e->>'body', ''), 240),
    left(coalesce(nullif(e->>'tag', ''), 'bloomora'), 64),
    case when coalesce(e->>'url', '') ~ '^/' then left(e->>'url', 200) else '/app' end
  from jsonb_array_elements(v_items) e
  where e->>'send_at' is not null
    and (e->>'send_at')::timestamptz between now() and now() + interval '24 hours';

  get diagnostics v_count = row_count;
  return v_count;
end;
$$;

-- RPC cliente: cancelar avisos pendientes de un grupo
create or replace function public.push_schedule_cancel(
  p_cedula text,
  p_endpoint text,
  p_group_key text
)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  update public.scheduled_notifications
  set status = 'cancelled'
  where cedula = btrim(coalesce(p_cedula, ''))
    and endpoint = p_endpoint
    and group_key = p_group_key
    and status in ('pending', 'sending');
end;
$$;

-- Servidor: reclamar avisos que vencen en los próximos N segundos (solo service_role)
create or replace function public.push_claim_due(p_window_seconds integer default 15)
returns table (
  id uuid,
  send_at timestamptz,
  title text,
  body text,
  tag text,
  url text,
  endpoint text,
  p256dh text,
  auth text
)
language plpgsql
security definer
set search_path = public
as $$
#variable_conflict use_column
begin
  update public.scheduled_notifications
  set status = 'expired'
  where status = 'pending' and send_at < now() - interval '60 seconds';

  return query
  with due as (
    select n.id
    from public.scheduled_notifications n
    where n.status = 'pending'
      and n.send_at <= now() + make_interval(secs => greatest(1, least(p_window_seconds, 50)))
    order by n.send_at
    limit 500
    for update skip locked
  ),
  claimed as (
    update public.scheduled_notifications n
    set status = 'sending', claimed_at = now()
    from due
    where n.id = due.id
    returning n.id, n.send_at, n.title, n.body, n.tag, n.url, n.endpoint
  )
  select c.id, c.send_at, c.title, c.body, c.tag, c.url, c.endpoint, s.p256dh, s.auth
  from claimed c
  join public.push_subscriptions s on s.endpoint = c.endpoint;
end;
$$;

-- Cron: cada 10 s, si hay avisos por vencer, despierta la Edge Function
create or replace function public.push_dispatch_tick()
returns void
language plpgsql
security definer
set search_path = public, extensions
as $$
declare
  v_url text;
  v_secret text;
begin
  if not exists (
    select 1 from public.scheduled_notifications
    where status = 'pending' and send_at <= now() + interval '15 seconds'
  ) then
    return;
  end if;

  select decrypted_secret into v_url from vault.decrypted_secrets where name = 'bloomora_project_url';
  select decrypted_secret into v_secret from vault.decrypted_secrets where name = 'bloomora_push_cron_secret';
  if v_url is null or v_secret is null then
    return;
  end if;

  perform net.http_post(
    url := rtrim(v_url, '/') || '/functions/v1/bloomora-push-sender',
    headers := jsonb_build_object('Content-Type', 'application/json', 'x-cron-secret', v_secret),
    body := '{}'::jsonb,
    timeout_milliseconds := 10000
  );
end;
$$;

revoke all on function public.push_subscription_upsert(text, text, text, text, text) from public;
revoke all on function public.push_schedule_replace(text, text, text, jsonb) from public;
revoke all on function public.push_schedule_cancel(text, text, text) from public;
revoke all on function public.push_claim_due(integer) from public;
revoke all on function public.push_dispatch_tick() from public;

grant execute on function public.push_subscription_upsert(text, text, text, text, text) to anon, authenticated;
grant execute on function public.push_schedule_replace(text, text, text, jsonb) to anon, authenticated;
grant execute on function public.push_schedule_cancel(text, text, text) to anon, authenticated;
grant execute on function public.push_claim_due(integer) to service_role;

select cron.schedule('bloomora-push-tick', '10 seconds', $$select public.push_dispatch_tick()$$);
select cron.schedule(
  'bloomora-push-cleanup',
  '20 3 * * *',
  $$delete from public.scheduled_notifications where created_at < now() - interval '2 days'$$
);
