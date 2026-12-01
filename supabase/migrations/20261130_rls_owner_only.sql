-- Bloomora · cierra agenda_tasks y categories al dueño (auth.uid()).
-- No toca el resto de tablas. Ejecutar en el SQL Editor de Supabase.

-- 1) user_id si no existe
alter table public.agenda_tasks
  add column if not exists user_id uuid references auth.users(id) default auth.uid();

alter table public.categories
  add column if not exists user_id uuid references auth.users(id) default auth.uid();

-- 2) RLS
alter table public.agenda_tasks enable row level security;
alter table public.categories enable row level security;

-- 3) Quitar todas las políticas (nombres de 20260214, 20260415 y 20260417,
--    más cualquiera que exista en vivo).
drop policy if exists "phone_mode_agenda_all" on public.agenda_tasks;

drop policy if exists "categories_all_own" on public.categories;
drop policy if exists "categories_anon_all" on public.categories;

do $$
declare
  pol record;
begin
  for pol in
    select tablename, policyname
    from pg_policies
    where schemaname = 'public'
      and tablename in ('agenda_tasks', 'categories')
  loop
    execute format('drop policy if exists %I on public.%I', pol.policyname, pol.tablename);
  end loop;
end $$;

-- 4) anon ya no tiene privilegios de tabla
revoke all on table public.agenda_tasks from anon;
revoke all on table public.categories from anon;

-- 5) Solo el dueño autenticado.
-- Postgres no acepta WITH CHECK en SELECT/DELETE ni USING en INSERT.
-- Cada comando lleva la cláusula que sí aplica; ambas comparan user_id = auth.uid().
create policy "agenda_tasks_select_own"
on public.agenda_tasks
for select
to authenticated
using (user_id = auth.uid());

create policy "agenda_tasks_insert_own"
on public.agenda_tasks
for insert
to authenticated
with check (user_id = auth.uid());

create policy "agenda_tasks_update_own"
on public.agenda_tasks
for update
to authenticated
using (user_id = auth.uid())
with check (user_id = auth.uid());

create policy "agenda_tasks_delete_own"
on public.agenda_tasks
for delete
to authenticated
using (user_id = auth.uid());

create policy "categories_select_own"
on public.categories
for select
to authenticated
using (user_id = auth.uid());

create policy "categories_insert_own"
on public.categories
for insert
to authenticated
with check (user_id = auth.uid());

create policy "categories_update_own"
on public.categories
for update
to authenticated
using (user_id = auth.uid())
with check (user_id = auth.uid());

create policy "categories_delete_own"
on public.categories
for delete
to authenticated
using (user_id = auth.uid());

-- 6) Otras tablas de supabase/migrations con using (true) o with check (true).
--    No se modifican aquí.
--
-- public.profiles
--   phone_mode_profiles_all          20260214_phone_simple_mode.sql
--   profiles_anon_all                20260417_bloomora_simple_mode_rls_anon_core.sql
-- public.goals
--   phone_mode_goals_all             20260214_phone_simple_mode.sql
--   phone_mode_goals_all             20260415_bloomora_agenda_goals_lists_if_missing.sql
--   goals_anon_all                   20260417_bloomora_simple_mode_rls_anon_core.sql
-- public.goal_day_marks
--   phone_mode_goal_day_marks_all    20260214_phone_simple_mode.sql
--   phone_mode_goal_day_marks_all    20260415_bloomora_agenda_goals_lists_if_missing.sql
--   goal_day_marks_anon_all          20260416_bloomora_goal_marks_lists_goals_ui.sql
-- public.daily_plans
--   daily_plans_anon_all             20260417_bloomora_simple_mode_rls_anon_core.sql
-- public.goal_match_rules
--   goal_match_rules_anon_all        20260417_bloomora_simple_mode_rls_anon_core.sql
-- public.tasks
--   tasks_anon_all                   20260417_bloomora_simple_mode_rls_anon_core.sql
--   tasks_anon_all                   20260418_tasks_task_blocks_rls_reset.sql
-- public.task_blocks
--   task_blocks_anon_all             20260417_bloomora_simple_mode_rls_anon_core.sql
--   task_blocks_anon_all             20260418_tasks_task_blocks_rls_reset.sql
-- public.subtasks
--   subtasks_anon_all                20260417_bloomora_simple_mode_rls_anon_core.sql
-- public.task_goal_links
--   task_goal_links_anon_all         20260417_bloomora_simple_mode_rls_anon_core.sql
--   task_goal_links_anon_all         20260418_task_goal_links_rls_reset.sql
-- public.progress_logs
--   progress_logs_anon_all           20260417_bloomora_simple_mode_rls_anon_core.sql
-- public.task_completion_logs
--   task_completion_logs_anon_all    20260417_bloomora_simple_mode_rls_anon_core.sql
-- public.lists
--   phone_mode_lists_all             20260214_phone_simple_mode.sql
--   phone_mode_lists_all             20260415_bloomora_agenda_goals_lists_if_missing.sql
--   lists_anon_all                   20260416_bloomora_goal_marks_lists_goals_ui.sql
-- public.list_items
--   phone_mode_list_items_all        20260214_phone_simple_mode.sql
--   phone_mode_list_items_all        20260415_bloomora_agenda_goals_lists_if_missing.sql
--   list_items_anon_all              20260416_bloomora_goal_marks_lists_goals_ui.sql
-- public.english_notes
--   english_notes_anon_all           20260527_english_notes.sql
--   english_notes_anon_all           20260528_fix_english_notes.sql
--   english_notes_anon_all           20260529_english_notes_align_existing_table.sql
-- public.flashcards_english
--   flashcards_english_anon_all      20260522_flashcards_english.sql
--   flashcards_english_anon_all      20260523_fix_flashcards_english.sql
