-- 4Dストレッチ予約表：Supabase（athelete-tracker プロジェクト）で1回だけ実行
create table if not exists public.stretch_meta (
  key text primary key,
  value jsonb not null,
  updated_at timestamptz not null default now()
);
create table if not exists public.stretch_marks (
  day date not null,
  member_id int not null,
  v smallint not null check (v in (0,1,2)),  -- 0=不要 1=希望 2=空き枠利用
  updated_at timestamptz not null default now(),
  primary key (day, member_id)
);
alter table public.stretch_meta enable row level security;
alter table public.stretch_marks enable row level security;
drop policy if exists open_all on public.stretch_meta;
drop policy if exists open_all on public.stretch_marks;
create policy open_all on public.stretch_meta for all to anon, authenticated using (true) with check (true);
create policy open_all on public.stretch_marks for all to anon, authenticated using (true) with check (true);
insert into public.stretch_meta(key,value) values ('config', '{"start": "2026-11-30", "price": 500, "dir": -1, "members": [{"id": 1, "name": "川井", "g": 0}, {"id": 2, "name": "服部", "g": 0}, {"id": 3, "name": "関根", "g": 0}, {"id": 4, "name": "石井", "g": 0}, {"id": 5, "name": "船津", "g": 0}, {"id": 6, "name": "金井", "g": 1}, {"id": 7, "name": "対比地", "g": 1}, {"id": 8, "name": "小谷野", "g": 1}, {"id": 9, "name": "吉田", "g": 1}, {"id": 10, "name": "田口", "g": 1}, {"id": 11, "name": "倉林", "g": 2}, {"id": 12, "name": "松村", "g": 2}, {"id": 13, "name": "大熊", "g": 2}, {"id": 14, "name": "長岡", "g": 2}, {"id": 15, "name": "島津", "g": 2}, {"id": 16, "name": "萩原（2年）", "g": 3}, {"id": 17, "name": "金子", "g": 3}, {"id": 18, "name": "坂庭", "g": 3}, {"id": 19, "name": "水野", "g": 3}, {"id": 20, "name": "植松", "g": 3}, {"id": 21, "name": "大沼", "g": 4}, {"id": 22, "name": "小倉", "g": 4}, {"id": 23, "name": "新井", "g": 4}, {"id": 24, "name": "喜多見", "g": 4}, {"id": 25, "name": "木村", "g": 4}, {"id": 26, "name": "込山", "g": 5}, {"id": 27, "name": "島田", "g": 5}, {"id": 28, "name": "菅原", "g": 5}, {"id": 29, "name": "鈴木", "g": 5}, {"id": 30, "name": "田部井", "g": 5}, {"id": 31, "name": "鳥海", "g": 6}, {"id": 32, "name": "西山", "g": 6}, {"id": 33, "name": "萩原（1年）", "g": 6}, {"id": 34, "name": "浜田", "g": 6}, {"id": 35, "name": "天笠", "g": 6}]}'::jsonb)
on conflict (key) do nothing;
