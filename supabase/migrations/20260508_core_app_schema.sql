begin;

create extension if not exists pgcrypto;

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create or replace function public.is_church_member(target_church uuid)
returns boolean
language sql
security definer
set search_path = public
as $$
  select exists (
    select 1
    from public.memberships m
    where m.church_id = target_church
      and m.user_id = auth.uid()
      and m.is_active = true
  );
$$;

create or replace function public.is_church_admin(target_church uuid)
returns boolean
language sql
security definer
set search_path = public
as $$
  select exists (
    select 1
    from public.memberships m
    where m.church_id = target_church
      and m.user_id = auth.uid()
      and m.is_active = true
      and m.role in ('church_admin', 'admin')
  );
$$;

create table if not exists public.users (
  id uuid primary key references auth.users(id) on delete cascade,
  email text,
  display_name text not null default '',
  phone text,
  profile_picture_url text,
  bio text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.notification_preferences (
  user_id uuid primary key references auth.users(id) on delete cascade,
  push_enabled boolean not null default true,
  email_enabled boolean not null default true,
  church_updates boolean not null default true,
  bible_reminders boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.churches (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  logo_url text,
  banner_url text,
  denomination text,
  description text,
  location_address text,
  live_stream_url text,
  status text not null default 'pending' check (status in ('pending', 'verified', 'rejected', 'suspended')),
  verified_at timestamptz,
  created_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.churches
  add column if not exists created_by uuid references auth.users(id) on delete set null;

create table if not exists public.memberships (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  church_id uuid not null references public.churches(id) on delete cascade,
  role text not null default 'user' check (role in ('user', 'church_admin', 'moderator', 'admin')),
  is_active boolean not null default true,
  joined_at timestamptz not null default now(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (user_id, church_id)
);

create table if not exists public.announcements (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null references public.churches(id) on delete cascade,
  title text not null,
  content text not null,
  created_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.events (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null references public.churches(id) on delete cascade,
  title text not null,
  description text,
  event_date timestamptz not null,
  location text,
  created_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.sermons (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null references public.churches(id) on delete cascade,
  title text not null,
  pastor_name text,
  description text,
  video_url text,
  audio_url text,
  sermon_date timestamptz not null default now(),
  created_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.prayer_requests (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null references public.churches(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  description text,
  is_anonymous boolean not null default false,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.donations (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null references public.churches(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  amount numeric(12,2) not null check (amount > 0),
  currency text not null default 'UGX',
  provider text,
  phone_number text,
  giving_type text not null default 'Offering',
  reference text,
  provider_reference text,
  status text not null default 'pending' check (status in ('pending', 'processing', 'success', 'failed', 'cancelled')),
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.notifications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  church_id uuid references public.churches(id) on delete cascade,
  type text not null default 'general',
  title text not null,
  body text not null,
  data jsonb not null default '{}'::jsonb,
  is_read boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.verification_documents (
  id uuid primary key default gen_random_uuid(),
  church_id uuid references public.churches(id) on delete cascade,
  document_type text not null,
  document_url text not null,
  status text not null default 'pending' check (status in ('pending', 'approved', 'rejected')),
  reviewed_by uuid references auth.users(id) on delete set null,
  reviewed_at timestamptz,
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.bible_translations (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  name text not null,
  language text not null,
  description text,
  version text,
  copyright text,
  is_public boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.bible_verses (
  id uuid primary key default gen_random_uuid(),
  translation_id uuid not null references public.bible_translations(id) on delete cascade,
  book_name text not null,
  chapter integer not null,
  verse integer not null,
  text text not null,
  is_offline boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (translation_id, book_name, chapter, verse)
);

create table if not exists public.bible_bookmarks (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  verse_id uuid not null references public.bible_verses(id) on delete cascade,
  highlight_color text not null default 'yellow',
  note text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (user_id, verse_id)
);

create index if not exists churches_status_idx on public.churches (status);
create index if not exists memberships_user_id_idx on public.memberships (user_id);
create index if not exists memberships_church_id_idx on public.memberships (church_id);
create index if not exists announcements_church_id_created_at_idx on public.announcements (church_id, created_at desc);
create index if not exists events_church_id_event_date_idx on public.events (church_id, event_date desc);
create index if not exists sermons_church_id_sermon_date_idx on public.sermons (church_id, sermon_date desc);
create index if not exists prayer_requests_church_id_created_at_idx on public.prayer_requests (church_id, created_at desc);
create index if not exists donations_church_id_created_at_idx on public.donations (church_id, created_at desc);
create index if not exists notifications_user_id_created_at_idx on public.notifications (user_id, created_at desc);
create index if not exists bible_verses_translation_ref_idx on public.bible_verses (translation_id, book_name, chapter, verse);
create index if not exists bible_bookmarks_user_id_created_at_idx on public.bible_bookmarks (user_id, created_at desc);

alter table public.users enable row level security;
alter table public.notification_preferences enable row level security;
alter table public.churches enable row level security;
alter table public.memberships enable row level security;
alter table public.announcements enable row level security;
alter table public.events enable row level security;
alter table public.sermons enable row level security;
alter table public.prayer_requests enable row level security;
alter table public.donations enable row level security;
alter table public.notifications enable row level security;
alter table public.verification_documents enable row level security;
alter table public.bible_translations enable row level security;
alter table public.bible_verses enable row level security;
alter table public.bible_bookmarks enable row level security;

grant select, insert, update, delete on public.users to authenticated;
grant select, insert, update, delete on public.notification_preferences to authenticated;
grant select, insert, update, delete on public.churches to authenticated;
grant select, insert, update, delete on public.memberships to authenticated;
grant select, insert, update, delete on public.announcements to authenticated;
grant select, insert, update, delete on public.events to authenticated;
grant select, insert, update, delete on public.sermons to authenticated;
grant select, insert, update, delete on public.prayer_requests to authenticated;
grant select, insert, update, delete on public.donations to authenticated;
grant select, insert, update, delete on public.notifications to authenticated;
grant select, insert, update, delete on public.verification_documents to authenticated;
grant select, insert, update, delete on public.bible_translations to authenticated;
grant select, insert, update, delete on public.bible_verses to authenticated;
grant select, insert, update, delete on public.bible_bookmarks to authenticated;

grant select on public.churches to anon;
grant select on public.bible_translations to anon;
grant select on public.bible_verses to anon;

drop policy if exists "Users can read own profile" on public.users;
create policy "Users can read own profile"
  on public.users
  for select
  using (auth.uid() = id);

drop policy if exists "Users can create own profile" on public.users;
create policy "Users can create own profile"
  on public.users
  for insert
  with check (auth.uid() = id);

drop policy if exists "Users can update own profile" on public.users;
create policy "Users can update own profile"
  on public.users
  for update
  using (auth.uid() = id)
  with check (auth.uid() = id);

drop policy if exists "Users can manage own notification preferences" on public.notification_preferences;
create policy "Users can manage own notification preferences"
  on public.notification_preferences
  for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Churches are publicly readable when verified" on public.churches;
create policy "Churches are publicly readable when verified"
  on public.churches
  for select
  using (status = 'verified' or created_by = auth.uid() or public.is_church_member(id));

drop policy if exists "Authenticated users can register churches" on public.churches;
create policy "Authenticated users can register churches"
  on public.churches
  for insert
  with check (auth.uid() = created_by);

drop policy if exists "Church creators and admins can update churches" on public.churches;
create policy "Church creators and admins can update churches"
  on public.churches
  for update
  using (created_by = auth.uid() or public.is_church_admin(id))
  with check (created_by = auth.uid() or public.is_church_admin(id));

drop policy if exists "Members can read memberships" on public.memberships;
create policy "Members can read memberships"
  on public.memberships
  for select
  using (user_id = auth.uid() or public.is_church_admin(church_id));

drop policy if exists "Users can join churches" on public.memberships;
create policy "Users can join churches"
  on public.memberships
  for insert
  with check (user_id = auth.uid() or public.is_church_admin(church_id));

drop policy if exists "Users and admins can update memberships" on public.memberships;
create policy "Users and admins can update memberships"
  on public.memberships
  for update
  using (user_id = auth.uid() or public.is_church_admin(church_id))
  with check (user_id = auth.uid() or public.is_church_admin(church_id));

drop policy if exists "Church content is visible to members" on public.announcements;
create policy "Church content is visible to members"
  on public.announcements
  for select
  using (public.is_church_member(church_id) or public.is_church_admin(church_id));

drop policy if exists "Church admins can write announcements" on public.announcements;
create policy "Church admins can write announcements"
  on public.announcements
  for all
  using (public.is_church_admin(church_id))
  with check (public.is_church_admin(church_id));

drop policy if exists "Church events are visible to members" on public.events;
create policy "Church events are visible to members"
  on public.events
  for select
  using (public.is_church_member(church_id) or public.is_church_admin(church_id));

drop policy if exists "Church admins can write events" on public.events;
create policy "Church admins can write events"
  on public.events
  for all
  using (public.is_church_admin(church_id))
  with check (public.is_church_admin(church_id));

drop policy if exists "Church sermons are visible to members" on public.sermons;
create policy "Church sermons are visible to members"
  on public.sermons
  for select
  using (public.is_church_member(church_id) or public.is_church_admin(church_id));

drop policy if exists "Church admins can write sermons" on public.sermons;
create policy "Church admins can write sermons"
  on public.sermons
  for all
  using (public.is_church_admin(church_id))
  with check (public.is_church_admin(church_id));

drop policy if exists "Prayer requests are visible to members" on public.prayer_requests;
create policy "Prayer requests are visible to members"
  on public.prayer_requests
  for select
  using (public.is_church_member(church_id) or public.is_church_admin(church_id) or user_id = auth.uid());

drop policy if exists "Members can post prayer requests" on public.prayer_requests;
create policy "Members can post prayer requests"
  on public.prayer_requests
  for insert
  with check (user_id = auth.uid() and public.is_church_member(church_id));

drop policy if exists "Users can view own donations" on public.donations;
create policy "Users can view own donations"
  on public.donations
  for select
  using (user_id = auth.uid() or public.is_church_admin(church_id));

drop policy if exists "Users can create donation intents" on public.donations;
create policy "Users can create donation intents"
  on public.donations
  for insert
  with check (user_id = auth.uid());

drop policy if exists "Users can update own donation intents" on public.donations;
create policy "Users can update own donation intents"
  on public.donations
  for update
  using (user_id = auth.uid())
  with check (user_id = auth.uid());

drop policy if exists "Users can view own notifications" on public.notifications;
create policy "Users can view own notifications"
  on public.notifications
  for select
  using (user_id = auth.uid());

drop policy if exists "Users can manage own notifications" on public.notifications;
create policy "Users can manage own notifications"
  on public.notifications
  for update
  using (user_id = auth.uid())
  with check (user_id = auth.uid());

drop policy if exists "Admins can manage verification documents" on public.verification_documents;
create policy "Admins can manage verification documents"
  on public.verification_documents
  for all
  using (church_id is null or public.is_church_admin(church_id))
  with check (church_id is null or public.is_church_admin(church_id));

drop policy if exists "Public can read bible translations" on public.bible_translations;
create policy "Public can read bible translations"
  on public.bible_translations
  for select
  using (is_public = true);

drop policy if exists "Public can read bible verses from public translations" on public.bible_verses;
create policy "Public can read bible verses from public translations"
  on public.bible_verses
  for select
  using (
    exists (
      select 1
      from public.bible_translations t
      where t.id = bible_verses.translation_id
        and t.is_public = true
    )
  );

drop policy if exists "Users can manage own bible bookmarks" on public.bible_bookmarks;
create policy "Users can manage own bible bookmarks"
  on public.bible_bookmarks
  for all
  using (user_id = auth.uid())
  with check (user_id = auth.uid());

commit;