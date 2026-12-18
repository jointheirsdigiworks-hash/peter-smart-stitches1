-- Run in the Supabase SQL Editor for the Peter Smart Stitches project.
create extension if not exists pgcrypto;

create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

create table if not exists public.measurement_enquiries (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  phone text not null,
  email text,
  garment text not null,
  style text,
  fitting_date date,
  measurements jsonb not null default '{}'::jsonb,
  notes text,
  attachment_path text,
  status text not null default 'new' check (status in ('new','contacted','in_progress','completed','cancelled')),
  created_at timestamptz not null default now()
);

create table if not exists public.fitting_appointments (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  phone text not null,
  email text,
  appointment_date date not null,
  preferred_time text,
  service text,
  notes text,
  status text not null default 'requested' check (status in ('requested','confirmed','rescheduled','completed','cancelled')),
  created_at timestamptz not null default now()
);

alter table public.admin_users enable row level security;
alter table public.measurement_enquiries enable row level security;
alter table public.fitting_appointments enable row level security;
-- No anon/authenticated table policies are intentionally created. Public submissions
-- go through server routes using the server-only service role key; admin data is
-- fetched server-side only after checking admin_users membership.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('private-measurements','private-measurements',false,8388608,array['image/jpeg','image/png','image/webp','application/pdf'])
on conflict (id) do update set public=false, file_size_limit=8388608, allowed_mime_types=excluded.allowed_mime_types;

-- After creating the first administrator in Supabase Authentication > Users,
-- copy that user's UUID and run this separately:
-- insert into public.admin_users (user_id) values ('YOUR-AUTH-USER-UUID');
