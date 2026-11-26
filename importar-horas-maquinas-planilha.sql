-- Horas de máquina do Confinamento de março a setembro/2026, vindas da planilha do Pedro
-- (só existe o total em R$ por máquina e mês, sem o detalhe por dia).
-- Cada total vira UM lançamento no último dia do mês, com horas = valor ÷ R$120/h.
-- Só roda se ainda não houver importação (evita duplicar). Não mexe em nenhum lançamento existente.
insert into uso_maquina (maquina_id, empresa_beneficiada_id, data, responsavel, servico, horimetro_inicial, horimetro_final, valor_hora, observacao)
select maquina_id, 4, data::date, 'Importado da planilha', 'Total do mês (sem detalhe por dia)', 0, round(valor / 120.0, 4), 120,
       'Total do mês importado da planilha do Confinamento (R$ ' || valor || '). Horas = valor ÷ 120.'
from (values
  (2, '2026-03-31', 2676.00),   -- Trator A750
  (3, '2026-04-30', 4728.00),   -- Trator A800
  (3, '2026-05-31', 3348.00),
  (4, '2026-03-31', 4056.00),   -- Trator A990
  (4, '2026-04-30', 4536.00),
  (4, '2026-05-31', 6930.00),
  (4, '2026-09-30', 14808.00),
  (1, '2026-04-30', 2208.00),   -- Carregadeira
  (1, '2026-05-31', 2264.00),
  (1, '2026-09-30', 12948.00)
) as v(maquina_id, data, valor)
where not exists (select 1 from uso_maquina where observacao like 'Total do mês importado da planilha do Confinamento%');
