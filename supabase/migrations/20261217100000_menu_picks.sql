-- 사용자가 "이거 먹을래요"를 누른 메뉴 기록 (익명 insert만 허용, 집계는 view로만 공개)
create table public.menu_picks (
  id bigint generated always as identity primary key,
  menu text not null check (char_length(menu) <= 32),
  meal text not null check (meal in ('아침','점심','저녁')),
  company text not null check (company in ('혼밥','친구','연인','지인')),
  created_at timestamptz not null default now()
);
alter table public.menu_picks enable row level security;
create policy "anyone can insert menu_picks" on public.menu_picks for insert to anon with check (true);

create view public.menu_stats as
  select menu, count(*)::int as cnt from public.menu_picks group by menu;

grant usage on schema public to anon;
grant insert on public.menu_picks to anon;
grant select on public.menu_stats to anon;
