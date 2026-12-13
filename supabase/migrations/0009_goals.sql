-- Goals: what the person wants to be able to do again (walk 10 km, lift 10 kg, sleep through the night), as a
-- realistic target or a big goal, measured as a number (km, kg, minutes…) or yes / no, with what the doctor or
-- physio says about it. goal_logs holds each "where am I now"; the first one is the starting point.
create table public.goals (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  problem_id uuid references public.problems(id) on delete set null,
  title text not null check (length(title) between 1 and 120),
  kind text not null default 'target' check (kind in ('target', 'dream')),
  measure text not null default 'number' check (measure in ('number', 'yesno')),
  unit text not null default '' check (length(unit) <= 30),
  target numeric check (target is null or (target >= 0 and target <= 1000000)),
  higher_better boolean not null default true,
  due_on date,
  why text not null default '' check (length(why) <= 2000),
  doctor_status text not null default 'not_discussed' check (doctor_status in ('not_discussed', 'realistic', 'not_yet', 'not_realistic')),
  doctor_note text not null default '' check (length(doctor_note) <= 2000),
  discuss boolean not null default true,
  status text not null default 'active' check (status in ('active', 'achieved', 'archived')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index goals_user_idx on public.goals (user_id);
alter table public.goals enable row level security;
create policy "own goals" on public.goals for all to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));

create table public.goal_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  goal_id uuid not null references public.goals(id) on delete cascade,
  at timestamptz not null default now(),
  value numeric check (value is null or (value >= 0 and value <= 1000000)),
  able boolean,
  note text not null default '' check (length(note) <= 2000),
  created_at timestamptz not null default now()
);
create index goal_logs_goal_idx on public.goal_logs (goal_id, at);
create index goal_logs_user_idx on public.goal_logs (user_id);
alter table public.goal_logs enable row level security;
create policy "own goal logs" on public.goal_logs for all to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
