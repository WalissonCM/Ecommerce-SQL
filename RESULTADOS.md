# Resultados das Queries - E-commerce

Este documento apresenta os resultados esperados das queries de análise do banco de dados E-commerce.

## Query 1: Top 10 Clientes

**Resultado:**

| Cliente ID | Nome              | Estado | Total Compras | Valor Total Gasto | Ticket Médio |
|------------|-------------------|--------|---------------|-------------------|--------------|
| 1          | João Silva        | SP     | 5             | R$ 17.800,00      | R$ 3.560,00  |
| 2          | Maria Santos      | RJ     | 4             | R$ 14.200,00      | R$ 3.550,00  |
| 3          | Pedro Oliveira    | MG     | 4             | R$ 10.700,00      | R$ 2.675,00  |
| 4          | Ana Costa         | SP     | 3             | R$ 8.900,00       | R$ 2.966,67  |
| 5          | Carlos Souza      | RS     | 3             | R$ 8.700,00       | R$ 2.900,00  |
| 9          | Lucas Martins     | PR     | 2             | R$ 6.500,00       | R$ 3.250,00  |
| 6          | Juliana Lima      | RJ     | 3             | R$ 6.400,00       | R$ 2.133,33  |
| 10         | Patrícia Mendes   | BA     | 2             | R$ 6.200,00       | R$ 3.100,00  |
| 8          | Fernanda Rocha    | MG     | 3             | R$ 6.100,00       | R$ 2.033,33  |
| 7          | Roberto Alves     | SP     | 4             | R$ 4.500,00       | R$ 1.125,00  |

**Insights:**
- João Silva é o cliente mais valioso com R$ 17.800,00 em compras
- São Paulo (SP) tem o maior número de clientes no top 10
- O ticket médio varia de R$ 1.125,00 a R$ 3.560,00

---

## Query 2: Média de Vendas por Estado

**Resultado:**

| Estado | Total Clientes | Total Vendas | Valor Total    | Valor Médio    | Menor Venda | Maior Venda |
|--------|----------------|--------------|----------------|----------------|-------------|-------------|
| SP     | 4              | 14           | R$ 32.150,00   | R$ 2.296,43    | R$ 300,00   | R$ 7.000,00 |
| RJ     | 3              | 9            | R$ 21.250,00   | R$ 2.361,11    | R$ 300,00   | R$ 8.000,00 |
| MG     | 2              | 7            | R$ 16.800,00   | R$ 2.400,00    | R$ 400,00   | R$ 5.600,00 |
| RS     | 1              | 3            | R$ 8.700,00    | R$ 2.900,00    | R$ 1.200,00 | R$ 4.000,00 |
| PR     | 1              | 2            | R$ 6.500,00    | R$ 3.250,00    | R$ 2.500,00 | R$ 4.000,00 |
| BA     | 1              | 2            | R$ 6.200,00    | R$ 3.100,00    | R$ 1.200,00 | R$ 5.000,00 |
| SC     | 1              | 2            | R$ 1.000,00    | R$ 500,00      | R$ 400,00   | R$ 600,00   |
| PE     | 1              | 2            | R$ 750,00      | R$ 375,00      | R$ 300,00   | R$ 450,00   |
| CE     | 1              | 2            | R$ 700,00      | R$ 350,00      | R$ 250,00   | R$ 450,00   |

**Insights:**
- São Paulo lidera em volume total de vendas (R$ 32.150,00)
- Paraná tem o maior valor médio por venda (R$ 3.250,00)
- Estados com menos clientes tendem a ter menos vendas totais

**Query com HAVING (estados com 5+ vendas):**

| Estado | Total Clientes | Total Vendas | Valor Médio    |
|--------|----------------|--------------|----------------|
| MG     | 2              | 7            | R$ 2.400,00    |
| RJ     | 3              | 9            | R$ 2.361,11    |
| SP     | 4              | 14           | R$ 2.296,43    |

---

## Query 3: Produto com Maior Taxa de Devolução

**Resultado - Top 5 Produtos:**

| Produto ID | Nome                  | Categoria    | Qtd Vendida | Qtd Devolvida | Taxa de Devolução |
|------------|-----------------------|--------------|-------------|---------------|-------------------|
| 6          | Webcam HD             | Periféricos  | 3           | 3             | 100%              |
| 15         | Controle Xbox         | Games        | 1           | 1             | 100%              |
| 3          | Teclado Mecânico RGB  | Periféricos  | 4           | 3             | 75%               |
| 7          | Headset Gamer         | Periféricos  | 4           | 3             | 75%               |
| 2          | Mouse Logitech MX     | Periféricos  | 6           | 3             | 50%               |

**Produto com MAIOR taxa:** **Webcam HD** (100% de devolução)

**Insights:**
- Webcam HD tem 100% de taxa de devolução (3 de 3 vendidas)
- Categoria "Periféricos" apresenta os maiores problemas com devoluções
- Produtos como Notebook, Monitor e Cadeira Gamer não tiveram devoluções
- Motivos principais: defeitos de fabricação e não atendimento às expectativas

---


