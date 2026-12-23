-- Synchronisation of Gym Force: a copy of each account's rows, exchanged
-- with the account's devices.
--
-- The app's own database (SQLite, on the device) is the source of truth: it
-- keeps the shape and the rules of the data. The server keeps the rows as
-- the devices send them and knows nothing of the tables: one table holds
-- every row of every account, its columns in a JSON object. A new local
-- table or column needs nothing here.
--
-- A row is found by
--   user_id     whose row it is,
--   table_name  the SQL name of its local table,
--   row_key     the values of its local key as a JSON list, e.g.
--               ["2026-12-14"],
-- and holds
--   data        its columns, as JSON has them,
--   updated_at  when it last changed on a device,
--   deleted_at  set for a row deleted on a device; data then keeps only
--               the key, so nothing of a deleted row stays here,
--   server_seq  the number of the row's latest change, growing within an
--               account; a device asks for the rows after the last number
--               it took.
--
-- The later change of a row wins: a change whose updated_at is older than
-- the stored one is left out. A change is merged into the stored row, so a
-- column that the sending version of the app does not know yet keeps its
-- value.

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

-- ---------------------------------------------------------------------
-- The rows
-- ---------------------------------------------------------------------

create table public.sync_rows (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  table_name text not null,
  row_key text not null,
  data jsonb not null check (jsonb_typeof(data) = 'object'),
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_seq bigint not null,
  primary key (user_id, table_name, row_key)
);

-- Each user reaches only their own rows, and can add and change them but
-- not remove them: a deletion is a change too.
alter table public.sync_rows enable row level security;

create policy sync_select on public.sync_rows for select to authenticated
  using (user_id = (select auth.uid()));
create policy sync_insert on public.sync_rows for insert to authenticated
  with check (user_id = (select auth.uid()));
create policy sync_update on public.sync_rows for update to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

revoke all on public.sync_rows from anon, authenticated;
grant select, insert, update on public.sync_rows to authenticated;

-- What sync_pull() asks for: an account's rows after a number.
create index sync_rows_seq_idx on public.sync_rows (user_id, server_seq);

-- Runs before every insert and update of a row. Leaves out a change older
-- than the row, merges the others into it and numbers them.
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

  if new.deleted_at is not null then
    -- The key has no empty values; the rest of the row goes.
    new.data := jsonb_strip_nulls(new.data);
  elsif tg_op = 'UPDATE' then
    -- A column the sending version of the app does not know keeps its
    -- value. A deleted row kept only its key, so nothing of it comes back.
    new.data := old.data || new.data;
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

revoke all on function public.sync_stamp() from public, anon, authenticated;

create trigger sync_stamp before insert or update on public.sync_rows
  for each row execute function public.sync_stamp();

-- The rows of the signed-in user changed after the change numbered
-- "since", as { "table": [row, ...] }: each row its data with updated_at,
-- deleted_at and server_seq beside its columns. A table without changes is
-- left out.
--
-- One call, as one statement, reads all rows as of the same moment, so a
-- row never comes without the row it points at. It gives one value, so the
-- API's limit on the number of rows an answer has does not cut it.
create function public.sync_pull(since bigint) returns jsonb
language sql
stable
security invoker
set search_path = ''
as $$
  select coalesce(
    jsonb_object_agg(changed.table_name, changed.changed_rows),
    '{}'::jsonb
  )
  from (
    select
      synced.table_name,
      jsonb_agg(
        synced.data || jsonb_build_object(
          'updated_at', synced.updated_at,
          'deleted_at', synced.deleted_at,
          'server_seq', synced.server_seq
        )
        order by synced.server_seq
      ) as changed_rows
    from public.sync_rows as synced
    where synced.user_id = (select auth.uid()) and synced.server_seq > since
    group by synced.table_name
  ) as changed;
$$;

revoke all on function public.sync_pull(bigint) from public, anon;
grant execute on function public.sync_pull(bigint) to authenticated;
