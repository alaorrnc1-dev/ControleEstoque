-- Execute no SQL Editor do Supabase para persistir clientes, campanhas e extrato de fidelidade
create table if not exists public.loyalty_customers (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  doc text,
  phone text,
  email text,
  points numeric(12,0) not null default 0,
  cashback numeric(12,2) not null default 0,
  created_at timestamptz not null default now()
);

create table if not exists public.loyalty_campaigns (
  id text primary key,
  code text not null,
  name text not null,
  type text not null check (type in ('percent', 'fixed')),
  value numeric(12,2) not null default 0,
  min_purchase numeric(12,2) not null default 0,
  active boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.loyalty_transactions (
  id uuid primary key default gen_random_uuid(),
  customer_id uuid references public.loyalty_customers(id) on delete set null,
  customer_name text not null,
  doc_number text,
  discount_total numeric(12,2) not null default 0,
  points_delta numeric(12,0) not null default 0,
  created_at timestamptz not null default now()
);

grant select, insert, update, delete on table public.loyalty_customers, public.loyalty_campaigns, public.loyalty_transactions to anon, authenticated;
alter table public.loyalty_customers enable row level security;
alter table public.loyalty_campaigns enable row level security;
alter table public.loyalty_transactions enable row level security;

drop policy if exists "Acesso total loyalty_customers" on public.loyalty_customers;
create policy "Acesso total loyalty_customers" on public.loyalty_customers for all using (true) with check (true);

drop policy if exists "Acesso total loyalty_campaigns" on public.loyalty_campaigns;
create policy "Acesso total loyalty_campaigns" on public.loyalty_campaigns for all using (true) with check (true);

drop policy if exists "Acesso total loyalty_transactions" on public.loyalty_transactions;
create policy "Acesso total loyalty_transactions" on public.loyalty_transactions for all using (true) with check (true);