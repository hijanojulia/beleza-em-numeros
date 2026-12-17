# Beleza em Números


![Participação por marca em categoria simulada](grafico-participacao.png)

Estudo pessoal de participação de marcas em beleza, moda e casa, com dados simulados.

> Dados públicos/simulados para demonstração do método. Nenhum dado interno de empresa.

## Problema

Quais marcas ganharam espaço nas categorias simuladas e o que pode explicar esse movimento?

## Método

1. **Modelagem em SQL** . base analítica estruturada e validada (BigQuery/Databricks SQL)
2. **Cruzamento de fontes de fontes** . cruzamento de fontes externas com a leitura interna simulada
3. **Dashboard** . Looker Studio/Power BI com filtros por categoria, marca e período
4. **Insight** . uma frase por gráfico: o que mudou, por quê e o que decidir

## Exemplo de consulta, participação por marca e mês

```sql
SELECT
  mes,
  categoria,
  marca,
  SUM(vendas) AS vendas_marca,
  SUM(SUM(vendas)) OVER (PARTITION BY mes, categoria) AS vendas_categoria,
  SUM(vendas) / SUM(SUM(vendas)) OVER (PARTITION BY mes, categoria) AS participacao
FROM base_mercado_simulada
GROUP BY mes, categoria, marca
ORDER BY mes, categoria, participacao DESC;
```

## O que este projeto demonstra

SQL analítico · window functions · modelagem de base · dashboards · storytelling de dados · estudos de dados

## Evidência (base simulada deste repositório)

Base: `dados-simulados.csv` . 6 meses × 3 categorias (Beleza e Cuidados, Moda Feminina, Casa e Decoração) × 5 marcas. Categorias propositalmente distantes de qualquer empregador: o objetivo é demonstrar método, não reproduzir contexto interno. Consultas em `consultas.sql`.

| Marca | Variação jul a dez |
|---|---|
| Marca A | **+4,39 p.p.** |
| Marca C | +2,78 p.p. |
| Outras | −1,39 p.p. |
| Marca D | −2,21 p.p. |
| Marca B | **−3,57 p.p.** |

**Leitura:** A e C ganham juntas 7,17 pontos percentuais, quase tudo vindo de B. Vale olhar o que A e C fizeram de diferente em preço e variedade de produtos.

**Limitação:** dados simulados; em produção, a leitura exige cruzamento de fontes e validação de cobertura antes da decisão.

## O que eu aprendi / ensino aqui
Window function para participação sem subquery repetida e variação em pontos percentuais, sem confundir com percentual simples.
