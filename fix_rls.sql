-- ================================================================
-- EXODUS — Final RLS fix (plain SQL only, no DO $$ block)
-- Paste entire file into Supabase SQL Editor and run.
-- ================================================================

-- ── DROP every possible policy on churches ───────────────────────
drop policy if exists "churches_public_select"            on public.churches;
drop policy if exists "churches_admin_update"             on public.churches;
drop policy if exists "churches_select_all"               on public.churches;
drop policy if exists "churches_update_own"               on public.churches;
drop policy if exists "churches_insert_auth"              on public.churches;
drop policy if exists "churches_select"                   on public.churches;
drop policy if exists "churches_insert"                   on public.churches;
drop policy if exists "churches_update"                   on public.churches;
drop policy if exists "members_can_select_their_churches" on public.churches;
drop policy if exists "Enable read access for all users"  on public.churches;
drop policy if exists "Allow public read"                 on public.churches;

-- ── DROP every possible policy on memberships ────────────────────
drop policy if exists "memberships_select_own"       on public.memberships;
drop policy if exists "memberships_insert_own"       on public.memberships;
drop policy if exists "memberships_update_own"       on public.memberships;
drop policy if exists "memberships_delete_own"       on public.memberships;
drop policy if exists "memberships_select"           on public.memberships;
drop policy if exists "memberships_insert"           on public.memberships;
drop policy if exists "memberships_update"           on public.memberships;
drop policy if exists "memberships_delete"           on public.memberships;
drop policy if exists "users_select_own_memberships" on public.memberships;

-- ── DROP every possible policy on church_memberships (legacy) ────
drop policy if exists "memberships_select_own"            on public.church_memberships;
drop policy if exists "memberships_insert_own"            on public.church_memberships;
drop policy if exists "memberships_delete_own"            on public.church_memberships;
drop policy if exists "users_select_own_memberships"      on public.church_memberships;
drop policy if exists "members_can_select_their_churches" on public.church_memberships;

-- ── DROP every possible policy on content tables ─────────────────
drop policy if exists "announcements_member_select" on public.announcements;
drop policy if exists "announcements_admin_insert"  on public.announcements;
drop policy if exists "announcements_select"        on public.announcements;
drop policy if exists "announcements_insert"        on public.announcements;

drop policy if exists "events_member_select" on public.events;
drop policy if exists "events_admin_insert"  on public.events;
drop policy if exists "events_select"        on public.events;
drop policy if exists "events_insert"        on public.events;

drop policy if exists "sermons_member_select" on public.sermons;
drop policy if exists "sermons_admin_insert"  on public.sermons;
drop policy if exists "sermons_select"        on public.sermons;
drop policy if exists "sermons_insert"        on public.sermons;

drop policy if exists "prayer_member_select"     on public.prayer_requests;
drop policy if exists "prayer_insert_own"        on public.prayer_requests;
drop policy if exists "prayer_requests_select"   on public.prayer_requests;
drop policy if exists "prayer_requests_insert"   on public.prayer_requests;

drop policy if exists "live_streams_select" on public.live_streams;
drop policy if exists "live_streams_insert" on public.live_streams;

drop policy if exists "transactions_select" on public.transactions;
drop policy if exists "transactions_insert" on public.transactions;

drop policy if exists "users_select_own" on public.users;
drop policy if exists "users_update_own" on public.users;
drop policy if exists "users_insert_own" on public.users;
drop policy if exists "users_select"     on public.users;
drop policy if exists "users_insert"     on public.users;
drop policy if exists "users_update"     on public.users;

drop policy if exists "notif_prefs_own" on public.notification_preferences;
drop policy if exists "notif_prefs_all" on public.notification_preferences;

drop policy if exists "hymns_select"    on public.hymns;
drop policy if exists "prayers_select"  on public.prayers;
drop policy if exists "devotions_select" on public.devotions;

-- ================================================================
-- RECREATE — clean policies with zero cross-table recursion
-- ================================================================

-- ── CHURCHES: simple true — anyone can read ──────────────────────
create policy "churches_select"
  on public.churches for select using (true);

create policy "churches_insert"
  on public.churches for insert with check (auth.uid() is not null);

create policy "churches_update"
  on public.churches for update using (admin_id = auth.uid());

-- ── MEMBERSHIPS: auth.uid() only, no churches subquery ───────────
create policy "memberships_select"
  on public.memberships for select using (user_id = auth.uid());

create policy "memberships_insert"
  on public.memberships for insert with check (user_id = auth.uid());

create policy "memberships_update"
  on public.memberships for update using (user_id = auth.uid());

create policy "memberships_delete"
  on public.memberships for delete using (user_id = auth.uid());

-- ── ANNOUNCEMENTS ────────────────────────────────────────────────
create policy "announcements_select"
  on public.announcements for select
  using (exists (
    select 1 from public.memberships m
    where m.church_id = announcements.church_id
      and m.user_id = auth.uid()
      and m.is_active = true
  ));

create policy "announcements_insert"
  on public.announcements for insert
  with check (exists (
    select 1 from public.memberships m
    where m.church_id = announcements.church_id
      and m.user_id = auth.uid()
      and m.role in ('church_admin','moderator','admin')
      and m.is_active = true
  ));

-- ── EVENTS ───────────────────────────────────────────────────────
create policy "events_select"
  on public.events for select
  using (
    is_public = true
    or exists (
      select 1 from public.memberships m
      where m.church_id = events.church_id
        and m.user_id = auth.uid()
        and m.is_active = true
    )
  );

create policy "events_insert"
  on public.events for insert
  with check (exists (
    select 1 from public.memberships m
    where m.church_id = events.church_id
      and m.user_id = auth.uid()
      and m.role in ('church_admin','moderator','admin')
      and m.is_active = true
  ));

-- ── SERMONS ──────────────────────────────────────────────────────
create policy "sermons_select"
  on public.sermons for select
  using (exists (
    select 1 from public.memberships m
    where m.church_id = sermons.church_id
      and m.user_id = auth.uid()
      and m.is_active = true
  ));

create policy "sermons_insert"
  on public.sermons for insert
  with check (exists (
    select 1 from public.memberships m
    where m.church_id = sermons.church_id
      and m.user_id = auth.uid()
      and m.role in ('church_admin','moderator','admin')
      and m.is_active = true
  ));

-- ── PRAYER REQUESTS ──────────────────────────────────────────────
create policy "prayer_requests_select"
  on public.prayer_requests for select
  using (exists (
    select 1 from public.memberships m
    where m.church_id = prayer_requests.church_id
      and m.user_id = auth.uid()
      and m.is_active = true
  ));

create policy "prayer_requests_insert"
  on public.prayer_requests for insert
  with check (user_id = auth.uid());

-- ── LIVE STREAMS ─────────────────────────────────────────────────
create policy "live_streams_select"
  on public.live_streams for select
  using (exists (
    select 1 from public.memberships m
    where m.church_id = live_streams.church_id
      and m.user_id = auth.uid()
      and m.is_active = true
  ));

create policy "live_streams_insert"
  on public.live_streams for insert
  with check (exists (
    select 1 from public.memberships m
    where m.church_id = live_streams.church_id
      and m.user_id = auth.uid()
      and m.role in ('church_admin','moderator','admin')
      and m.is_active = true
  ));

-- ── TRANSACTIONS ─────────────────────────────────────────────────
create policy "transactions_select"
  on public.transactions for select using (user_id = auth.uid());

create policy "transactions_insert"
  on public.transactions for insert with check (user_id = auth.uid());

-- ── USERS ────────────────────────────────────────────────────────
create policy "users_select"
  on public.users for select using (id = auth.uid());

create policy "users_insert"
  on public.users for insert with check (id = auth.uid());

create policy "users_update"
  on public.users for update using (id = auth.uid());

-- ── NOTIFICATION PREFERENCES ─────────────────────────────────────
create policy "notif_prefs_all"
  on public.notification_preferences for all using (user_id = auth.uid());

-- ── HYMNS / PRAYERS / DEVOTIONS ──────────────────────────────────
create policy "hymns_select"   on public.hymns     for select using (is_public = true);
create policy "prayers_select" on public.prayers   for select using (is_public = true);
create policy "devotions_select" on public.devotions for select using (true);

-- ── Add missing column + make admin_id nullable ──────────────────
alter table public.churches add column if not exists live_stream_url text;
alter table public.churches alter column admin_id drop not null;
