-- Market Share & Competitividade — consultas de evidência
-- Base: dados-simulados.csv (mes, categoria, marca, vendas_mil, preco_medio)

-- 1) Share por marca e mês (window function)
SELECT
  mes,
  categoria,
  marca,
  SUM(vendas_mil) AS vendas_marca,
  SUM(SUM(vendas_mil)) OVER (PARTITION BY mes, categoria) AS vendas_categoria,
  SUM(vendas_mil) / SUM(SUM(vendas_mil)) OVER (PARTITION BY mes, categoria) AS share
FROM dados_simulados
GROUP BY mes, categoria, marca
ORDER BY mes, categoria, share DESC;

-- 2) Variação de share em pontos percentuais (primeiro vs. último mês)
WITH share_mensal AS (
  SELECT
    mes,
    marca,
    SUM(vendas_mil) / SUM(SUM(vendas_mil)) OVER (PARTITION BY mes) AS share
  FROM dados_simulados
  GROUP BY mes, marca
)
SELECT
  marca,
  MAX(CASE WHEN mes = '2026-07' THEN share END) AS share_inicial,
  MAX(CASE WHEN mes = '2026-12' THEN share END) AS share_final,
  (MAX(CASE WHEN mes = '2026-12' THEN share END)
   - MAX(CASE WHEN mes = '2026-07' THEN share END)) * 100 AS variacao_pp
FROM share_mensal
GROUP BY marca
ORDER BY variacao_pp DESC;
