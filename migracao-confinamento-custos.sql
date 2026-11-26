-- Confinamento: custos lançados à mão para o cálculo do custo da diária
-- (roça, plantio da cana, sobra de silo etc.). Valor pode ser negativo (ex.: sobra de silo que abate o custo).
-- Ração e máquinas NÃO ficam aqui: vêm sozinhas das Vendas da Fábrica de Sal e do Uso Diário de Máquinas.
-- Só cria tabela nova: não altera nada existente.
create table if not exists confinamento_custos (
  id serial primary key,
  data date not null,
  descricao text not null,
  valor numeric not null,
  observacao text,
  criado_em timestamptz not null default now()
);
alter table confinamento_custos disable row level security;

-- os dois custos de volumoso que constam na planilha do Pedro (aba custo diaria)
insert into confinamento_custos (data, descricao, valor, observacao)
select * from (values
  ('2026-09-01'::date, 'Custo fixo da roça', 28838::numeric, 'Da planilha custo diaria (B2/C2)'),
  ('2026-09-01'::date, 'Plantio da cana',     8000::numeric,  'Da planilha custo diaria (B3/C3)')
) as v(data, descricao, valor, observacao)
where not exists (select 1 from confinamento_custos);
