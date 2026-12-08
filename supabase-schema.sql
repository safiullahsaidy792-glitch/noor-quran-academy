-- Noor Quran Academy database schema
-- Run in Supabase SQL Editor. Keep public sign-ups disabled.
create extension if not exists pgcrypto;
create table if not exists public.students (
 id uuid primary key default gen_random_uuid(), full_name text not null,
 guardian_name text, contact text, age_group text check (age_group in ('ماشومان','لویان')),
 course text, status text default 'فعال', created_at timestamptz not null default now()
);
create table if not exists public.lessons (
 id uuid primary key default gen_random_uuid(), student_id uuid not null references public.students(id) on delete cascade,
 lesson_date date not null, start_time time, topic text, meeting_link text, created_at timestamptz not null default now()
);
create table if not exists public.attendance (
 id uuid primary key default gen_random_uuid(), student_id uuid not null references public.students(id) on delete cascade,
 lesson_date date not null, status text not null check(status in ('حاضر','غایب','رخصت')), created_at timestamptz not null default now()
);
create table if not exists public.progress (
 id uuid primary key default gen_random_uuid(), student_id uuid not null references public.students(id) on delete cascade,
 course text, stage text not null, notes text, created_at timestamptz not null default now()
);
create table if not exists public.payments (
 id uuid primary key default gen_random_uuid(), student_id uuid not null references public.students(id) on delete cascade,
 amount numeric(10,2) not null check(amount >= 0), currency text default 'USD', payment_date date not null,
 status text default 'ورکړل شوی', notes text, created_at timestamptz not null default now()
);
-- Enable row-level security on every table.
alter table public.students enable row level security;
alter table public.lessons enable row level security;
alter table public.attendance enable row level security;
alter table public.progress enable row level security;
alter table public.payments enable row level security;
-- Access is limited to authenticated users. Create only the teacher's account manually
-- in Supabase Dashboard > Authentication > Users; disable public sign-ups.
do $$ declare t text; begin
 foreach t in array array['students','lessons','attendance','progress','payments'] loop
  execute format('drop policy if exists "teacher only all" on public.%I',t);
  execute format('create policy "teacher only all" on public.%I for all to authenticated using (true) with check (true)',t);
 end loop;
end $$;
