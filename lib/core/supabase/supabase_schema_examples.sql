-- ============================================================
-- EXODUS — Uganda Church Connect  |  Supabase Schema
-- ============================================================

-- ── Users profile ────────────────────────────────────────────
create table if not exists public.users (
  id uuid primary key references auth.users(id) on delete cascade,
  email text not null,
  display_name text,
  phone text,
  profile_picture_url text,
  bio text,
  created_at timestamptz not null default now(),
  updated_at timestamptz
);
alter table public.users enable row level security;
create policy "users_select_own" on public.users for select using (id = auth.uid());
create policy "users_update_own" on public.users for update using (id = auth.uid());

-- ── Churches ─────────────────────────────────────────────────
create table if not exists public.churches (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  denomination text,
  description text,
  location text,
  logo_url text,
  banner_url text,
  live_stream_url text,
  is_verified boolean not null default false,
  created_at timestamptz not null default now()
);
alter table public.churches enable row level security;
-- Anyone can discover churches
create policy "churches_public_select" on public.churches for select using (true);
-- Only admins can update their church
create policy "churches_admin_update" on public.churches for update
  using (exists (
    select 1 from public.church_memberships cm
    where cm.church_id = churches.id
      and cm.user_id = auth.uid()
      and cm.role = 'admin'
  ));

-- ── Church memberships ───────────────────────────────────────
create table if not exists public.church_memberships (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  church_id uuid not null references public.churches(id) on delete cascade,
  role text not null default 'member' check (role in ('member', 'leader', 'admin')),
  created_at timestamptz not null default now(),
  unique (user_id, church_id)
);
alter table public.church_memberships enable row level security;
create policy "memberships_select_own" on public.church_memberships for select using (user_id = auth.uid());
create policy "memberships_insert_own" on public.church_memberships for insert with check (user_id = auth.uid());
create policy "memberships_delete_own" on public.church_memberships for delete using (user_id = auth.uid());

-- ── Announcements ────────────────────────────────────────────
create table if not exists public.announcements (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null references public.churches(id) on delete cascade,
  title text not null,
  body text not null,
  author_name text,
  created_at timestamptz not null default now()
);
alter table public.announcements enable row level security;
create policy "announcements_member_select" on public.announcements for select
  using (exists (
    select 1 from public.church_memberships cm
    where cm.church_id = announcements.church_id and cm.user_id = auth.uid()
  ));
create policy "announcements_admin_insert" on public.announcements for insert
  with check (exists (
    select 1 from public.church_memberships cm
    where cm.church_id = announcements.church_id
      and cm.user_id = auth.uid()
      and cm.role in ('admin', 'leader')
  ));

-- ── Church events ────────────────────────────────────────────
create table if not exists public.church_events (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null references public.churches(id) on delete cascade,
  title text not null,
  description text,
  location text,
  starts_at timestamptz not null,
  ends_at timestamptz,
  created_at timestamptz not null default now()
);
alter table public.church_events enable row level security;
create policy "events_member_select" on public.church_events for select
  using (exists (
    select 1 from public.church_memberships cm
    where cm.church_id = church_events.church_id and cm.user_id = auth.uid()
  ));
create policy "events_admin_insert" on public.church_events for insert
  with check (exists (
    select 1 from public.church_memberships cm
    where cm.church_id = church_events.church_id
      and cm.user_id = auth.uid()
      and cm.role in ('admin', 'leader')
  ));

-- ── Sermons ──────────────────────────────────────────────────
create table if not exists public.sermons (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null references public.churches(id) on delete cascade,
  title text not null,
  preacher text not null,
  description text,
  video_url text,
  audio_url text,
  created_at timestamptz not null default now()
);
alter table public.sermons enable row level security;
create policy "sermons_member_select" on public.sermons for select
  using (exists (
    select 1 from public.church_memberships cm
    where cm.church_id = sermons.church_id and cm.user_id = auth.uid()
  ));
create policy "sermons_admin_insert" on public.sermons for insert
  with check (exists (
    select 1 from public.church_memberships cm
    where cm.church_id = sermons.church_id
      and cm.user_id = auth.uid()
      and cm.role in ('admin', 'leader')
  ));

-- ── Prayer requests ──────────────────────────────────────────
create table if not exists public.prayer_requests (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null references public.churches(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  body text not null,
  is_anonymous boolean not null default false,
  display_name text,
  created_at timestamptz not null default now()
);
alter table public.prayer_requests enable row level security;
create policy "prayer_member_select" on public.prayer_requests for select
  using (exists (
    select 1 from public.church_memberships cm
    where cm.church_id = prayer_requests.church_id and cm.user_id = auth.uid()
  ));
create policy "prayer_insert_own" on public.prayer_requests for insert
  with check (user_id = auth.uid());

-- ── Notification preferences ─────────────────────────────────
create table if not exists public.notification_preferences (
  user_id uuid primary key references auth.users(id) on delete cascade,
  announcements boolean not null default true,
  events boolean not null default true,
  sermons boolean not null default true,
  live_stream boolean not null default true
);
alter table public.notification_preferences enable row level security;
create policy "notif_prefs_own" on public.notification_preferences
  for all using (user_id = auth.uid());
