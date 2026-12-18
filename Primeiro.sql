-- Configurações globais ou do usuário (tema, nome da empresa, etc.)
create table if not exists app_settings (
  id text primary key default 'default',
  theme text default 'orange',
  company_name text default 'StockPro ERP',
  low_stock_alert int default 5,
  updated_at timestamptz default now()
);

-- Categorias e Fornecedores
create table if not exists suppliers (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  contact text,
  phone text,
  email text,
  created_at timestamptz default now()
);

-- Produtos
create table if not exists products (
  id uuid primary key default gen_random_uuid(),
  sku text unique,
  barcode text,
  name text not null,
  category text,
  supplier_id uuid references suppliers(id) on delete set null,
  cost_price numeric(12,2) default 0,
  sale_price numeric(12,2) default 0,
  quantity numeric(12,3) default 0,
  min_quantity numeric(12,3) default 0,
  updated_at timestamptz default now()
);

-- Movimentações e Auditoria
create table if not exists stock_movements (
  id uuid primary key default gen_random_uuid(),
  product_id uuid references products(id) on delete cascade,
  type text not null check (type in ('in', 'out', 'adjust', 'inventory')),
  quantity numeric(12,3) not null,
  previous_qty numeric(12,3),
  new_qty numeric(12,3),
  notes text,
  created_at timestamptz default now()
);
