-- AI Engineer OS: run this entire script in Supabase SQL Editor.
create extension if not exists pgcrypto;

create table if not exists public.daily_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  log_date date not null,
  study_hours numeric(4,2) not null default 0 check (study_hours >= 0 and study_hours <= 16),
  subject text not null,
  topic text not null,
  notes text default '',
  status text not null default 'Completed',
  created_at timestamptz not null default now()
);
create index if not exists daily_logs_user_date_idx on public.daily_logs(user_id, log_date desc);

create table if not exists public.dsa_problems (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  platform text not null default 'LeetCode',
  pattern text not null,
  difficulty text not null default 'Easy',
  solved boolean not null default false,
  solve_minutes integer not null default 0,
  notes text default '',
  created_at timestamptz not null default now()
);
create index if not exists dsa_user_created_idx on public.dsa_problems(user_id, created_at desc);

create table if not exists public.projects (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  status text not null default 'Not started',
  progress integer not null default 0 check (progress between 0 and 100),
  github_url text default '',
  notes text default '',
  created_at timestamptz not null default now()
);

create table if not exists public.assessments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  assessment_date date not null default current_date,
  score numeric(6,2) not null default 0,
  max_score numeric(6,2) not null default 100 check (max_score > 0),
  notes text default '',
  created_at timestamptz not null default now()
);

alter table public.daily_logs enable row level security;
alter table public.dsa_problems enable row level security;
alter table public.projects enable row level security;
alter table public.assessments enable row level security;

do $$ begin
  create policy "Users manage their own daily logs" on public.daily_logs for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
exception when duplicate_object then null; end $$;
do $$ begin
  create policy "Users manage their own DSA problems" on public.dsa_problems for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
exception when duplicate_object then null; end $$;
do $$ begin
  create policy "Users manage their own projects" on public.projects for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
exception when duplicate_object then null; end $$;
do $$ begin
  create policy "Users manage their own assessments" on public.assessments for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
exception when duplicate_object then null; end $$;


create table if not exists public.weekly_reviews (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  week_number integer not null check (week_number between 1 and 22),
  week_start date not null,
  hours_target numeric(5,2) not null default 72,
  hours_actual numeric(5,2) not null default 0,
  wins text default '',
  weak_areas text default '',
  next_actions text default '',
  created_at timestamptz not null default now(),
  unique(user_id, week_number)
);
create table if not exists public.user_settings (
  user_id uuid primary key references auth.users(id) on delete cascade,
  start_date date,
  updated_at timestamptz not null default now()
);
alter table public.weekly_reviews enable row level security;
alter table public.user_settings enable row level security;
do $$ begin
  create policy "Users manage their own weekly reviews" on public.weekly_reviews for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
exception when duplicate_object then null; end $$;
do $$ begin
  create policy "Users manage their own settings" on public.user_settings for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
exception when duplicate_object then null; end $$;
