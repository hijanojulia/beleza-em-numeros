# Market Share & Competitividade


![Share por marca em categoria simulada](imagem-share.png)

Leitura de participação de mercado por categoria e marca, do dado bruto ao insight de reunião.

> Dados públicos/simulados para demonstração do método. Nenhum dado interno de empresa.

## Problema

Quem está ganhando e quem está perdendo share, em quais categorias, e o que explica o movimento: preço, sortimento ou presença?

## Método

1. **Modelagem em SQL** — base analítica estruturada e validada (BigQuery/Databricks SQL)
2. **Triangulação de fontes** — cruzamento de fontes externas com a leitura interna simulada
3. **Dashboard** — Looker Studio/Power BI com filtros por categoria, marca e período
4. **Insight** — uma frase por gráfico: o que mudou, por quê e o que decidir

## Exemplo de consulta (share por marca e mês)

```sql
SELECT
  mes,
  categoria,
  marca,
  SUM(vendas) AS vendas_marca,
  SUM(SUM(vendas)) OVER (PARTITION BY mes, categoria) AS vendas_categoria,
  SUM(vendas) / SUM(SUM(vendas)) OVER (PARTITION BY mes, categoria) AS share
FROM base_mercado_simulada
GROUP BY mes, categoria, marca
ORDER BY mes, categoria, share DESC;
```

## O que este projeto demonstra

SQL analítico · window functions · modelagem de base · dashboards · storytelling de dados · inteligência de mercado

## Evidência (base simulada deste repositório)

Base: `dados-simulados.csv` — 6 meses × 3 categorias (Beleza e Cuidados, Moda Feminina, Casa e Decoração) × 5 marcas. Categorias propositalmente distantes de qualquer empregador: o objetivo é demonstrar método, não reproduzir contexto interno. Consultas em `consultas.sql`.

| Marca | Variação de share jul→dez |
|---|---|
| Marca A | **+4,39 p.p.** |
| Marca C | +2,78 p.p. |
| Outras | −1,39 p.p. |
| Marca D | −2,21 p.p. |
| Marca B | **−3,57 p.p.** |

**Insight:** o mercado está concentrando — A e C ganham juntas 7,17 p.p., quase tudo vindo de B. A pergunta de reunião deixa de ser “quem ganhou?” e vira “o que A e C fizeram em preço e sortimento que B não fez?”.

**Limitação:** dados simulados; em produção, a leitura exige triangulação de fontes e validação de cobertura antes da decisão.

## O que eu aprendi / ensino aqui
Window function para share sem subquery repetida, variação em pontos percentuais (não confundir com %) e leitura de concentração de mercado.
