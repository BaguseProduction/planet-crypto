-- Users
create table if not exists users (
  id uuid primary key default gen_random_uuid(),
  discord_id text unique not null,
  name text,
  email text,
  avatar text,
  is_member boolean default false,
  role text default 'user', -- 'user' | 'admin'
  rep integer default 0,
  joined_months integer default 0,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- Signals
create table if not exists signals (
  id uuid primary key default gen_random_uuid(),
  pair text not null,
  direction text not null check (direction in ('long', 'short')),
  entry_price numeric not null,
  take_profit numeric not null,
  stop_loss numeric not null,
  result_pct numeric,
  status text default 'open' check (status in ('open', 'tp_hit', 'sl_hit')),
  is_free boolean default false,
  notes text,
  created_at timestamptz default now(),
  closed_at timestamptz
);

-- Market updates
create table if not exists market_updates (
  id uuid primary key default gen_random_uuid(),
  week_label text not null,
  title text not null,
  body text not null,
  tags text[] default '{}',
  btc_change_pct numeric,
  fear_greed integer,
  btc_dominance numeric,
  is_free boolean default true,
  published_at timestamptz default now()
);

-- Videos
create table if not exists videos (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  youtube_id text not null,
  description text,
  duration_minutes integer not null,
  module_number integer not null,
  level text not null check (level in ('pemula', 'intermediate', 'advanced')),
  is_free boolean default false,
  created_at timestamptz default now()
);

-- RLS Policies
alter table users enable row level security;
alter table signals enable row level security;
alter table market_updates enable row level security;
alter table videos enable row level security;

-- Public dapat baca signal & video yang is_free = true
create policy "Public signals" on signals for select using (is_free = true);
create policy "Public market updates" on market_updates for select using (is_free = true);
create policy "Public videos" on videos for select using (is_free = true);

-- Service role dapat baca semua (untuk API routes)
create policy "Service all signals" on signals for all using (auth.role() = 'service_role');
create policy "Service all market_updates" on market_updates for all using (auth.role() = 'service_role');
create policy "Service all videos" on videos for all using (auth.role() = 'service_role');
create policy "Service all users" on users for all using (auth.role() = 'service_role');
