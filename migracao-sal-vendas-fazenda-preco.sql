-- Fábrica de Sal: vendas passam a registrar fazenda de destino, preço por kg e observação;
-- tabela de preços por produto (o preço por kg deixa de ser digitado linha a linha).
-- Só acrescenta colunas/tabelas: não altera nem apaga nenhum dado existente.

alter table sal_vendas add column if not exists fazenda_destino text;   -- Buriti, Canaã, Cipó, Carrapato...
alter table sal_vendas add column if not exists preco_kg numeric;
alter table sal_vendas add column if not exists observacao text;

create table if not exists sal_precos (
  produto text primary key,                                   -- mesmo nome usado em Produção e Vendas
  preco_kg numeric not null,
  empresa_padrao_id int references empresas(id),               -- quem normalmente compra esse produto
  atualizado_em timestamptz not null default now()
);
alter table sal_precos disable row level security;

-- preços e compradores que constam na planilha de novembro (VENDA PRODUTO PRONTO)
insert into sal_precos (produto, preco_kg, empresa_padrao_id) values
  ('Sal Adensado',       3.57, null),   -- Top Boi (Canaã, Cipó) ou Top Vacas (Carrapato): escolhe na venda
  ('Ração TIP',          1.99, 2),      -- ração dos bois (Top Boi)
  ('Ração das Vacas',    1.99, 3),      -- Top Vacas
  ('Ração Confinamento', 2.37, 4)       -- Confinamento
on conflict (produto) do nothing;
