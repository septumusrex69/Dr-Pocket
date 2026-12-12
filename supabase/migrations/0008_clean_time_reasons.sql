-- Clean time: the person's reasons for stopping (ticked from a list or their own), shown on the counter and
-- when a craving is logged.
alter table public.substances add column reasons text[] not null default '{}';
