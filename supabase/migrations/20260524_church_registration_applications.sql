begin;

insert into storage.buckets (id, name, public)
values ('church-registration-docs', 'church-registration-docs', false)
on conflict (id) do update
set public = excluded.public;

create table if not exists public.church_registration_applications (
  id uuid primary key default gen_random_uuid(),
  created_by uuid not null references auth.users(id) on delete cascade,
  church_name text not null,
  denomination text not null,
  church_type text not null default 'Independent Ministry' check (church_type in (
    'Mainstream Church',
    'Branch Church',
    'Independent Ministry',
    'Fellowship',
    'Faith-Based Organization',
    'Other'
  )),
  lead_pastor_name text not null,
  lead_pastor_title text,
  lead_pastor_nin text not null,
  lead_pastor_phone text not null,
  official_email text not null,
  ordination_note text,
  legal_basis text not null check (legal_basis in ('ursb', 'ngo_bureau', 'mother_church', 'marriage_license')),
  legal_reference_number text,
  mother_church_name text,
  mother_church_contact text,
  district text not null,
  sub_county text,
  parish text,
  village text,
  directions text,
  gps_latitude numeric(10,7),
  gps_longitude numeric(10,7),
  service_times text not null,
  programs text,
  collects_donations boolean not null default false,
  bank_account_name text,
  bank_account_number text,
  mobile_money_provider text,
  mobile_money_wallet_name text,
  mobile_money_wallet_number text,
  notes text,
  status text not null default 'pending_review' check (status in ('draft', 'pending_phase_1', 'pending_phase_2', 'pending_review', 'approved', 'rejected')),
  phase integer not null default 2 check (phase in (1, 2)),
  reviewed_by uuid references auth.users(id) on delete set null,
  reviewed_at timestamptz,
  review_notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.church_registration_files (
  id uuid primary key default gen_random_uuid(),
  application_id uuid not null references public.church_registration_applications(id) on delete cascade,
  file_type text not null,
  bucket_name text not null default 'church-registration-docs',
  storage_path text not null,
  original_name text not null,
  mime_type text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists church_registration_applications_created_by_idx
  on public.church_registration_applications (created_by);

create index if not exists church_registration_applications_status_idx
  on public.church_registration_applications (status);

create index if not exists church_registration_files_application_id_idx
  on public.church_registration_files (application_id);

alter table public.church_registration_applications enable row level security;
alter table public.church_registration_files enable row level security;

grant select, insert, update, delete on public.church_registration_applications to authenticated;
grant select, insert, update, delete on public.church_registration_files to authenticated;

drop policy if exists "Users can manage own church registration applications" on public.church_registration_applications;
create policy "Users can manage own church registration applications"
  on public.church_registration_applications
  for all
  using (auth.uid() = created_by)
  with check (auth.uid() = created_by);

drop policy if exists "Users can manage own church registration files" on public.church_registration_files;
create policy "Users can manage own church registration files"
  on public.church_registration_files
  for all
  using (
    exists (
      select 1
      from public.church_registration_applications a
      where a.id = application_id
        and a.created_by = auth.uid()
    )
  )
  with check (
    exists (
      select 1
      from public.church_registration_applications a
      where a.id = application_id
        and a.created_by = auth.uid()
    )
  );

drop trigger if exists set_updated_at_church_registration_applications on public.church_registration_applications;
create trigger set_updated_at_church_registration_applications
before update on public.church_registration_applications
for each row execute function public.set_updated_at();

drop trigger if exists set_updated_at_church_registration_files on public.church_registration_files;
create trigger set_updated_at_church_registration_files
before update on public.church_registration_files
for each row execute function public.set_updated_at();

drop policy if exists "Church registration uploads are private to owner" on storage.objects;
create policy "Church registration uploads are private to owner"
  on storage.objects
  for all
  to authenticated
  using (
    bucket_id = 'church-registration-docs'
    and split_part(name, '/', 1) = auth.uid()::text
  )
  with check (
    bucket_id = 'church-registration-docs'
    and split_part(name, '/', 1) = auth.uid()::text
  );

commit;