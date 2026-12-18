-- 1. Garantir permissão de uso no schema public
GRANT USAGE ON SCHEMA public TO anon, authenticated;

-- 2. Conceder permissões nas tabelas aos papéis anon e authenticated
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE
  public.app_settings,
  public.suppliers,
  public.products,
  public.stock_movements
TO anon, authenticated;

-- 3. Ativar RLS e criar políticas abertas (para uso sem login / fase de testes)
ALTER TABLE public.app_settings ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.suppliers ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.products ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.stock_movements ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Acesso total app_settings" ON public.app_settings FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Acesso total suppliers" ON public.suppliers FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Acesso total products" ON public.products FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Acesso total stock_movements" ON public.stock_movements FOR ALL USING (true) WITH CHECK (true);
