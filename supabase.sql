-- Enable UUID
create extension if not exists "pgcrypto";

-- Profiles table (one row per authenticated user)
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  phone text unique not null,
  full_name text not null,
  addr_bl text,
  addr_ph text,
  addr_subd text,
  addr_subd_other text,
  addr_other text,
  landmark text,
  is_admin boolean not null default false,
  created_at timestamptz not null default now()
);

-- Orders table
create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  user_id uuid not null references auth.users(id) on delete cascade,
  status text not null default 'New',
  order_type text not null,
  qty integer not null default 1,
  service text not null default 'Delivery',
  payment text not null default 'Cash on Delivery',
  delivery_fee text,
  delivery_schedule text not null default '10:00 AM to 4:00 PM',
  addr_bl text,
  addr_ph text,
  addr_subd text,
  addr_subd_other text,
  addr_other text,
  landmark text,
  notes text
);

-- Helpful index
create index if not exists orders_user_id_idx on public.orders(user_id);
create index if not exists orders_status_idx on public.orders(status);

-- Row Level Security
alter table public.profiles enable row level security;
alter table public.orders enable row level security;

-- PROFILES policies
-- Users can read/update their own profile
create policy "profiles_select_own"
on public.profiles for select
to authenticated
using (id = auth.uid());

create policy "profiles_update_own"
on public.profiles for update
to authenticated
using (id = auth.uid())
with check (id = auth.uid());

create policy "profiles_insert_own"
on public.profiles for insert
to authenticated
with check (id = auth.uid());

-- Admin can read all profiles
create policy "profiles_admin_select_all"
on public.profiles for select
to authenticated
using (exists (select 1 from public.profiles p where p.id = auth.uid() and p.is_admin = true));

-- ORDERS policies
-- Users can CRUD their own orders
create policy "orders_select_own"
on public.orders for select
to authenticated
using (user_id = auth.uid());

create policy "orders_insert_own"
on public.orders for insert
to authenticated
with check (user_id = auth.uid());

create policy "orders_update_own"
on public.orders for update
to authenticated
using (user_id = auth.uid())
with check (user_id = auth.uid());

create policy "orders_delete_own"
on public.orders for delete
to authenticated
using (user_id = auth.uid());

-- Admin can read/update all orders
create policy "orders_admin_select_all"
on public.orders for select
to authenticated
using (exists (select 1 from public.profiles p where p.id = auth.uid() and p.is_admin = true));

create policy "orders_admin_update_all"
on public.orders for update
to authenticated
using (exists (select 1 from public.profiles p where p.id = auth.uid() and p.is_admin = true))
with check (true);
