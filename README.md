# Análise SQL - E-commerce

## 📋 Cenário

Banco de dados fictício de E-commerce com as seguintes tabelas:
- **Clientes**: Informações dos clientes (nome, email, estado, cidade)
- **Produtos**: Catálogo de produtos (nome, categoria, preço, estoque)
- **Vendas**: Registro de vendas realizadas
- **Devoluções**: Registro de produtos devolvidos

## 🎯 Objetivos

O projeto responde a três questões principais de análise de dados:

1. **Quem são os top 10 clientes?** (por volume de vendas)
2. **Qual a média de vendas por estado?**
3. **Qual produto tem a maior taxa de devolução?**

## 📊 Resultados Esperados

### Query 1 - Top 10 Clientes
Retorna os 10 clientes com maior volume de compras, mostrando:
- Nome e email do cliente
- Estado
- Total de compras realizadas
- Valor total gasto
- Ticket médio

### Query 2 - Média de Vendas por Estado
Retorna estatísticas de vendas agrupadas por estado:
- Total de clientes por estado
- Total de vendas
- Valor total e médio das vendas
- Menor e maior venda

### Query 3 - Produto com Maior Taxa de Devolução
Identifica produtos com alta taxa de devolução, mostrando:
- Nome e categoria do produto
- Quantidade vendida vs. devolvida
- Taxa de devolução percentual
- Três versões da query com diferentes níveis de complexidade

## 🔍 Observações Técnicas

- Os scripts estão otimizados com índices para melhor performance
- Dados fictícios representam um cenário realista de E-commerce
- As queries incluem comentários explicativos detalhados
- Compatível com MySQL/MariaDB (ajustes mínimos para outros SGBDs)
