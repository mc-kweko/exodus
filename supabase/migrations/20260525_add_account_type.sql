begin;

-- Add account_type to users table
alter table public.users
  add column if not exists account_type text not null default 'member'
    check (account_type in ('member', 'official'));

-- Index for quick lookups by account type
create index if not exists users_account_type_idx on public.users (account_type);

-- Officials can read their own full profile (already covered by existing policy)
-- No extra RLS needed — account_type is just a column on the users row the user owns.

commit;
