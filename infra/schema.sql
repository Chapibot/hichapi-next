CREATE EXTENSION IF NOT EXISTS pgcrypto;

create table if not exists restaurants (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  whatsapp_number text,
  style_json jsonb default '{}'::jsonb,
  promo_quota int default 3,
  created_at timestamptz default now()
);

create table if not exists menu_items (
  id uuid primary key default gen_random_uuid(),
  restaurant_id uuid references restaurants(id) on delete cascade,
  sku text, name text not null, description text,
  price numeric(12,2) not null, tags text[], image_url text,
  available boolean default true
);

create table if not exists orders (
  id uuid primary key default gen_random_uuid(),
  restaurant_id uuid references restaurants(id) on delete cascade,
  table_number text, total numeric(12,2),
  status text check (status in ('pending','confirmed','done')) default 'pending',
  channel text default 'whatsapp', created_at timestamptz default now()
);

create table if not exists order_items (
  id uuid primary key default gen_random_uuid(),
  order_id uuid references orders(id) on delete cascade,
  sku text, name text, qty int default 1,
  unit_price numeric(12,2), addons_json jsonb default '[]'::jsonb
);

create table if not exists feedback (
  id uuid primary key default gen_random_uuid(),
  restaurant_id uuid references restaurants(id) on delete cascade,
  order_id uuid references orders(id) on delete set null,
  nps int check (nps between 0 and 10), comment text,
  created_at timestamptz default now()
);

create table if not exists instructions (
  id uuid primary key default gen_random_uuid(),
  restaurant_id uuid references restaurants(id) on delete cascade,
  type text check (type in ('promo','rule')) not null,
  trigger_text text not null, response_text text not null,
  valid_until timestamptz, active boolean default true
);

create table if not exists admin_overrides (
  id uuid primary key default gen_random_uuid(),
  restaurant_id uuid references restaurants(id) on delete cascade,
  new_quota int not null, reason text, created_at timestamptz default now()
);

create table if not exists analytics_daily (
  restaurant_id uuid references restaurants(id) on delete cascade,
  day date, conversations int default 0, orders int default 0,
  aov numeric(12,2) default 0, nps_avg numeric(4,2) default 0,
  top_items_json jsonb default '[]'::jsonb,
  primary key (restaurant_id, day)
);
