-- =========================================================
-- StockPro Suite — Tabela de Usuários e Permissões (app_users)
-- Execute no SQL Editor do Supabase
-- =========================================================

create table if not exists public.app_users (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  username text unique not null,
  password text not null,
  role text not null default 'operador'
    check (role in ('admin', 'gerente', 'operador', 'estoquista')),
  can_estoque boolean not null default true,
  can_pdv boolean not null default true,
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- Permissões para papéis públicos/autenticados do Supabase
grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on table public.app_users to anon, authenticated;

-- Row Level Security (seguro para reexecução)
alter table public.app_users enable row level security;

drop policy if exists "Acesso total app_users" on public.app_users;
create policy "Acesso total app_users"
  on public.app_users
  for all
  using (true)
  with check (true);

-- Usuário Administrador inicial (altere a senha após o primeiro login)
insert into public.app_users (name, username, password, role, can_estoque, can_pdv, active)
values ('Administrador', 'admin', '1234', 'admin', true, true, true)
on conflict (username) do nothing;