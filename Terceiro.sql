-- Cabeçalho da Venda
create table if not exists sales (
  id uuid primary key default gen_random_uuid(),
  total numeric(12,2) not null default 0,
  discount numeric(12,2) default 0,
  payment_method text not null, -- 'dinheiro', 'pix', 'credito', 'debito'
  notes text,
  created_at timestamptz default now()
);

-- Itens vendidos em cada venda
create table if not exists sale_items (
  id uuid primary key default gen_random_uuid(),
  sale_id uuid references sales(id) on delete cascade,
  product_id uuid references products(id) on delete set null,
  product_name text not null,
  quantity numeric(12,3) not null,
  unit_price numeric(12,2) not null,
  subtotal numeric(12,2) not null
);

-- Liberar acesso (seguindo o padrão atual do seu projeto)
grant select, insert, update, delete on table public.sales, public.sale_items to anon, authenticated;
alter table public.sales enable row level security;
alter table public.sale_items enable row level security;
create policy "Acesso total sales" on public.sales for all using (true) with check (true);
create policy "Acesso total sale_items" on public.sale_items for all using (true) with check (true);
