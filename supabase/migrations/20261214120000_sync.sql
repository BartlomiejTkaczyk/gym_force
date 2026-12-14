-- Synchronisation of Gym Force: a copy of each account's rows, exchanged
-- with the account's devices.
--
-- The app's own database (SQLite, on the device) is the source of truth for
-- the app and keeps the rules of the data. The server only keeps the rows:
-- the tables here mirror the local ones column by column, without the links
-- between them, and add
--   user_id     whose row it is,
--   deleted_at  set for a row deleted on a device; its other columns are
--               emptied, so nothing of a deleted row stays here,
--   server_seq  the number of the row's latest change, growing within an
--               account; a device asks for the rows after the last number
--               it took.
-- Every column of a row may be empty, as it is for a deleted row.
--
-- The later change of a row wins: an upsert whose updated_at is older than
-- the stored one is left out.
--
-- A column added to a local table must be added here too, and a new table
-- needs "select public.sync_track(...)". The app's test
-- test/shared/sync/server_schema_test.dart compares the two.

-- ---------------------------------------------------------------------
-- The change counter of each account
-- ---------------------------------------------------------------------

create table public.sync_heads (
  user_id uuid primary key references auth.users (id) on delete cascade,
  -- The number given to the account's latest change.
  seq bigint not null
);

-- Written only by sync_stamp(), which runs with its owner's rights.
alter table public.sync_heads enable row level security;
revoke all on public.sync_heads from anon, authenticated;

-- Runs before every insert and update of a synced row. Leaves out a change
-- older than the row, and numbers the others.
create function public.sync_stamp() returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  next_seq bigint;
begin
  if tg_op = 'UPDATE' and new.updated_at < old.updated_at then
    -- The row here changed later; it stays.
    return null;
  end if;

  -- Locks the account's counter until the transaction ends, so the numbers
  -- of an account become visible in order: a device that took everything
  -- up to a number has missed nothing below it.
  insert into public.sync_heads as head (user_id, seq)
  values (new.user_id, 1)
  on conflict (user_id) do update set seq = head.seq + 1
  returning head.seq into next_seq;

  new.server_seq := next_seq;
  return new;
end
$$;

-- Makes a table of rows a synced one: each user reaches only their own
-- rows, can add and change them but not remove them, and every change is
-- numbered.
create function public.sync_track(synced_table text) returns void
language plpgsql
set search_path = ''
as $$
begin
  execute format(
    'alter table public.%I enable row level security', synced_table);
  execute format(
    'create policy sync_select on public.%I for select to authenticated '
    'using (user_id = (select auth.uid()))', synced_table);
  execute format(
    'create policy sync_insert on public.%I for insert to authenticated '
    'with check (user_id = (select auth.uid()))', synced_table);
  execute format(
    'create policy sync_update on public.%I for update to authenticated '
    'using (user_id = (select auth.uid())) '
    'with check (user_id = (select auth.uid()))', synced_table);
  execute format(
    'revoke all on public.%I from anon, authenticated', synced_table);
  execute format(
    'grant select, insert, update on public.%I to authenticated',
    synced_table);
  execute format(
    'create index %I on public.%I (user_id, server_seq)',
    synced_table || '_sync_idx', synced_table);
  execute format(
    'create trigger sync_stamp before insert or update on public.%I '
    'for each row execute function public.sync_stamp()', synced_table);
end
$$;

revoke all on function public.sync_track(text) from public, anon, authenticated;

-- The rows of the signed-in user changed after the change numbered
-- "since", as { "table": [row, ...] }; a table without changes is left out.
--
-- One call reads all tables as of the same moment (the function is stable),
-- so a row never comes without the row it points at.
create function public.sync_pull(since bigint) returns jsonb
language plpgsql
stable
security invoker
set search_path = ''
as $$
declare
  result jsonb := '{}'::jsonb;
  synced_table text;
  changed jsonb;
begin
  for synced_table in
    select class.relname
    from pg_catalog.pg_trigger as trigger
    join pg_catalog.pg_class as class on class.oid = trigger.tgrelid
    join pg_catalog.pg_namespace as namespace
      on namespace.oid = class.relnamespace
    where trigger.tgname = 'sync_stamp' and namespace.nspname = 'public'
  loop
    execute format(
      'select jsonb_agg(to_jsonb(synced) - ''user_id'') '
      'from public.%I as synced '
      'where synced.user_id = (select auth.uid()) and synced.server_seq > $1',
      synced_table)
    into changed
    using since;

    if changed is not null then
      result := result || jsonb_build_object(synced_table, changed);
    end if;
  end loop;

  return result;
end
$$;

revoke all on function public.sync_pull(bigint) from public, anon;
grant execute on function public.sync_pull(bigint) to authenticated;

-- ---------------------------------------------------------------------
-- The tables, as in lib/shared/database/tables/
-- ---------------------------------------------------------------------

create table public.user_profiles (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  id integer not null default 1 check (id = 1),
  first_name text,
  last_name text,
  start_date date,
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_seq bigint not null,
  primary key (user_id, id)
);
select public.sync_track('user_profiles');

create table public.sleep_settings (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  id integer not null default 1 check (id = 1),
  goal_minutes integer,
  fall_asleep_minutes integer,
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_seq bigint not null,
  primary key (user_id, id)
);
select public.sync_track('sleep_settings');

create table public.food_settings (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  id integer not null default 1 check (id = 1),
  calories_kcal integer,
  protein_grams integer,
  carbs_grams integer,
  fat_grams integer,
  water_glasses integer,
  glass_ml integer,
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_seq bigint not null,
  primary key (user_id, id)
);
select public.sync_track('food_settings');

create table public.kpi_settings (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  id integer not null default 1 check (id = 1),
  plan_start_date date,
  steady_weight_grams integer,
  slight_loss_grams integer,
  weight_period_weeks integer,
  weigh_days integer,
  waist_period_weeks integer,
  waist_loss_min_mm integer,
  waist_loss_max_mm integer,
  waist_every_days integer,
  circumference_gain_min_mm integer,
  circumference_gain_max_mm integer,
  circumference_period_weeks integer,
  circumference_every_days integer,
  show_previous_photos boolean,
  photos_every_days integer,
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_seq bigint not null,
  primary key (user_id, id)
);
select public.sync_track('kpi_settings');

create table public.training_plans (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  id text not null,
  focus text,
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_seq bigint not null,
  primary key (user_id, id)
);
select public.sync_track('training_plans');

create table public.plan_exercises (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  id text not null,
  plan_id text,
  position integer,
  name text,
  sets integer,
  reps text,
  how_to text,
  video_url text,
  rest_seconds integer,
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_seq bigint not null,
  primary key (user_id, id)
);
select public.sync_track('plan_exercises');

create table public.weekly_training_schedules (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  week_start_date date not null,
  training_count integer,
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_seq bigint not null,
  primary key (user_id, week_start_date)
);
select public.sync_track('weekly_training_schedules');

create table public.scheduled_training_days (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  week_start_date date not null,
  weekday integer not null,
  start_minute_of_day integer,
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_seq bigint not null,
  primary key (user_id, week_start_date, weekday)
);
select public.sync_track('scheduled_training_days');

create table public.training_logs (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  id text not null,
  training_date date,
  status text,
  started_at timestamptz,
  finished_at timestamptz,
  plan_id text,
  open_exercise_id text,
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_seq bigint not null,
  primary key (user_id, id)
);
select public.sync_track('training_logs');

create table public.training_sets_log (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  training_log_id text not null,
  exercise_id text not null,
  position integer not null,
  weight_grams integer,
  reps integer,
  rating text,
  saved_at timestamptz,
  rest_ends_at timestamptz,
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_seq bigint not null,
  primary key (user_id, training_log_id, exercise_id, position)
);
select public.sync_track('training_sets_log');

create table public.supplements (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  id text not null,
  name text,
  dose text,
  shape text,
  color text,
  reminder_minute_of_day integer,
  position integer,
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_seq bigint not null,
  primary key (user_id, id)
);
select public.sync_track('supplements');

create table public.supplement_intakes (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  supplement_id text not null,
  taken_date date not null,
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_seq bigint not null,
  primary key (user_id, supplement_id, taken_date)
);
select public.sync_track('supplement_intakes');

create table public.water_intakes (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  intake_date date not null,
  drunk_ml integer,
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_seq bigint not null,
  primary key (user_id, intake_date)
);
select public.sync_track('water_intakes');

create table public.nutrition_intakes (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  intake_date date not null,
  calories_kcal integer,
  protein_grams integer,
  carbs_grams integer,
  fat_grams integer,
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_seq bigint not null,
  primary key (user_id, intake_date)
);
select public.sync_track('nutrition_intakes');

create table public.weight_measurements (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  measurement_date date not null,
  weight_grams integer,
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_seq bigint not null,
  primary key (user_id, measurement_date)
);
select public.sync_track('weight_measurements');

create table public.circumference_measurements (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  measurement_date date not null,
  body_part text not null,
  length_mm integer,
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_seq bigint not null,
  primary key (user_id, measurement_date, body_part)
);
select public.sync_track('circumference_measurements');

create table public.nights (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  id text not null,
  marked_at timestamptz,
  typed_asleep_at timestamptz,
  woke_at timestamptz,
  rating text,
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_seq bigint not null,
  primary key (user_id, id)
);
select public.sync_track('nights');
