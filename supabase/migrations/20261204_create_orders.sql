-- DIME Control Comercial: módulo de pedidos
-- Ejecutar en Supabase SQL Editor. No modifica tablas existentes.
create table if not exists public.orders (
  id text primary key,
  order_date date not null,
  delivery_date date not null,
  customer text not null,
  delivery_location text not null,
  status text not null default 'pending' check (status in ('pending','done')),
  created_by uuid not null references auth.users(id) on delete restrict,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create table if not exists public.order_items (
  id uuid primary key default gen_random_uuid(),
  order_id text not null references public.orders(id) on delete cascade,
  description text not null,
  quantity numeric(12,2) not null check (quantity > 0),
  created_at timestamptz not null default now()
);
create index if not exists orders_order_date_idx on public.orders(order_date);
create index if not exists orders_delivery_date_idx on public.orders(delivery_date);
create index if not exists orders_status_idx on public.orders(status);
create index if not exists order_items_order_id_idx on public.order_items(order_id);
alter table public.orders enable row level security;
alter table public.order_items enable row level security;
drop policy if exists "Authenticated users can manage all orders" on public.orders;
create policy "Authenticated users can manage all orders" on public.orders
for all to authenticated using (true) with check (true);
drop policy if exists "Authenticated users can manage all order items" on public.order_items;
create policy "Authenticated users can manage all order items" on public.order_items
for all to authenticated using (true) with check (true);
