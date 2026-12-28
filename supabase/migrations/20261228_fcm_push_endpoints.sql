-- Bloomora · b21: endpoints FCM (APK) y avisos compartidos entre dispositivos.
-- Ejecutar en SQL Editor de Supabase DESPUÉS de 20261129_web_push_notifications.sql.
-- Solo reemplaza 3 funciones (misma firma, conserva los grants); no toca tablas ni datos.
-- Rollback: volver a ejecutar estas 3 funciones desde 20261129_web_push_notifications.sql
-- y borrar las filas FCM: delete from public.push_subscriptions where endpoint like 'fcm:%';

-- Acepta endpoints Web Push (https://…) y FCM (fcm:<token>)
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
     or coalesce(p_auth, '') = '' or p_endpoint !~ '^(https://|fcm:.)' or char_length(p_endpoint) > 1000 then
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

-- Grupos compartidos (agenda, rutinas, goals-alarm, goals-sad): se programan en TODOS los
-- dispositivos de la cédula. Tabata y Pomodoro siguen solo en el dispositivo que llama.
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
  v_shared boolean := coalesce(p_group_key, '') in ('agenda', 'rutinas', 'goals-alarm', 'goals-sad');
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

  -- PC y celular pueden reprogramar a la vez: sin este candado quedarían avisos duplicados.
  if v_shared then
    perform pg_advisory_xact_lock(hashtext('bloomora-push:' || v_cedula || ':' || p_group_key));
  end if;

  update public.scheduled_notifications
  set status = 'cancelled'
  where group_key = p_group_key
    and status in ('pending', 'sending')
    and (endpoint = p_endpoint or (v_shared and cedula = v_cedula));

  insert into public.scheduled_notifications (cedula, endpoint, group_key, send_at, title, body, tag, url)
  select
    v_cedula,
    s.endpoint,
    p_group_key,
    (e->>'send_at')::timestamptz,
    left(coalesce(nullif(e->>'title', ''), 'Bloomora'), 120),
    left(coalesce(e->>'body', ''), 240),
    left(coalesce(nullif(e->>'tag', ''), 'bloomora'), 64),
    case when coalesce(e->>'url', '') ~ '^/' then left(e->>'url', 200) else '/app' end
  from public.push_subscriptions s
  cross join jsonb_array_elements(v_items) e
  where s.cedula = v_cedula
    and (s.endpoint = p_endpoint or v_shared)
    and e->>'send_at' is not null
    and (e->>'send_at')::timestamptz between now() and now() + interval '24 hours';

  get diagnostics v_count = row_count;
  return v_count;
end;
$$;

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
declare
  v_cedula text := btrim(coalesce(p_cedula, ''));
  v_shared boolean := false;
begin
  -- Solo un dispositivo registrado de la cédula puede cancelar en los demás.
  if coalesce(p_group_key, '') in ('agenda', 'rutinas', 'goals-alarm', 'goals-sad') then
    v_shared := exists (
      select 1 from public.push_subscriptions where endpoint = p_endpoint and cedula = v_cedula
    );
  end if;
  if v_shared then
    perform pg_advisory_xact_lock(hashtext('bloomora-push:' || v_cedula || ':' || p_group_key));
  end if;

  update public.scheduled_notifications
  set status = 'cancelled'
  where cedula = v_cedula
    and group_key = p_group_key
    and status in ('pending', 'sending')
    and (endpoint = p_endpoint or v_shared);
end;
$$;
