-- Clean time: substances the person wants to stop, cut down or keep track of (alcohol, a vape,
-- cigarettes…), and a log of each time they used it or had a craving. The clean-time counter runs
-- from the latest use (or from clean_since when nothing has been logged after it).
create table public.substances (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null check (length(name) between 1 and 60),
  kind text not null default 'other' check (kind in ('alcohol', 'vape', 'cigarettes', 'cannabis', 'other')),
  goal text not null default 'stop' check (goal in ('stop', 'cut_down', 'track')),
  unit text not null default '' check (length(unit) <= 30),
  clean_since timestamptz not null default now(),
  why text not null default '' check (length(why) <= 2000),
  archived boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index substances_user_idx on public.substances (user_id);
alter table public.substances enable row level security;
create policy "own substances" on public.substances for all to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));

create table public.substance_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  substance_id uuid not null references public.substances(id) on delete cascade,
  type text not null check (type in ('use', 'craving')),
  at timestamptz not null default now(),
  time_known boolean not null default true,
  amount numeric check (amount is null or (amount >= 0 and amount <= 10000)),
  strength smallint check (strength is null or strength between 0 and 10),
  reasons text[] not null default '{}',
  note text not null default '' check (length(note) <= 4000),
  created_at timestamptz not null default now()
);
create index substance_logs_user_at_idx on public.substance_logs (user_id, at desc);
create index substance_logs_substance_idx on public.substance_logs (substance_id, at desc);
alter table public.substance_logs enable row level security;
create policy "own substance logs" on public.substance_logs for all to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
