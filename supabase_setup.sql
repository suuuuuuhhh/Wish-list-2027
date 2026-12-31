-- 2027 위시 아카이브 · Supabase 테이블 생성 SQL
-- Supabase > SQL Editor 에 그대로 붙여넣고 Run 누르면 끝!

create table if not exists public.wish_rooms (
  id text primary key,
  title text not null,
  pin text not null unique,
  updated_at timestamptz default now()
);

create table if not exists public.wish_items (
  id text primary key,
  room_id text not null references public.wish_rooms(id) on delete cascade,
  text text not null,
  author text default '친구',
  link text default '',
  done boolean default false,
  done_date text default '',
  created_at bigint not null
);

create table if not exists public.wish_notices (
  room_id text primary key references public.wish_rooms(id) on delete cascade,
  notice_id text not null,
  text text not null,
  author text default '친구',
  notice_date text not null,
  updated_at timestamptz default now()
);

create table if not exists public.wish_objects (
  id text primary key,
  room_id text not null references public.wish_rooms(id) on delete cascade,
  kind text not null,
  obj_key text default '',
  src text default '',
  w int default 88,
  h int default 88,
  label text default '',
  created_at bigint not null
);

insert into public.wish_rooms (id, title, pin) values
  ('g1', '무리 1의 2027', '2027'),
  ('g2', '무리 2의 2027', '1004'),
  ('me', '수현 아카이브', '0115')
on conflict (id) do nothing;

-- 친구들 로그인 없이 바로 쓰기 위한 공개 RLS 정책
alter table public.wish_rooms enable row level security;
alter table public.wish_items enable row level security;
alter table public.wish_notices enable row level security;
alter table public.wish_objects enable row level security;

create policy "allow_all_rooms" on public.wish_rooms for all using (true) with check (true);
create policy "allow_all_items" on public.wish_items for all using (true) with check (true);
create policy "allow_all_notices" on public.wish_notices for all using (true) with check (true);
create policy "allow_all_objects" on public.wish_objects for all using (true) with check (true);
