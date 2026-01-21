-- =====================================================
-- Query 1: Top 10 Clientes por Volume de Vendas
-- =====================================================

SELECT 
    c.cliente_id,
    c.nome,
    c.email,
    c.estado,
    COUNT(v.venda_id) AS total_compras,
    SUM(v.valor_total) AS valor_total_gasto,
    AVG(v.valor_total) AS ticket_medio
FROM 
    Clientes c
INNER JOIN 
    Vendas v ON c.cliente_id = v.cliente_id
GROUP BY 
    c.cliente_id, c.nome, c.email, c.estado
ORDER BY 
    valor_total_gasto DESC
LIMIT 10;

-- Explicação:
-- - INNER JOIN: Une as tabelas Clientes e Vendas pela chave cliente_id
-- - GROUP BY: Agrupa os resultados por cliente para calcular totais
-- - COUNT(): Conta o número de compras de cada cliente
-- - SUM(): Soma o valor total gasto por cada cliente
-- - AVG(): Calcula o ticket médio (valor médio por compra)
-- - ORDER BY: Ordena do maior para o menor valor gasto
-- - LIMIT 10: Retorna apenas os 10 primeiros resultados

-- =====================================================
-- Query 2: Média de Vendas por Estado
-- =====================================================

SELECT 
    c.estado,
    COUNT(DISTINCT c.cliente_id) AS total_clientes,
    COUNT(v.venda_id) AS total_vendas,
    SUM(v.valor_total) AS valor_total_vendas,
    AVG(v.valor_total) AS valor_medio_venda,
    MIN(v.valor_total) AS menor_venda,
    MAX(v.valor_total) AS maior_venda
FROM 
    Clientes c
INNER JOIN 
    Vendas v ON c.cliente_id = v.cliente_id
GROUP BY 
    c.estado
ORDER BY 
    valor_total_vendas DESC;

-- Explicação:
-- - INNER JOIN: Une as tabelas Clientes e Vendas
-- - GROUP BY: Agrupa os resultados por estado
-- - COUNT(DISTINCT): Conta o número único de clientes por estado
-- - COUNT(): Conta o total de vendas por estado
-- - SUM(): Soma o valor total de todas as vendas do estado
-- - AVG(): Calcula a média do valor das vendas por estado
-- - MIN() e MAX(): Mostram a menor e maior venda do estado
-- - ORDER BY: Ordena pelos estados com maior volume de vendas

-- Query alternativa com HAVING para filtrar estados com mais de X vendas:

SELECT 
    c.estado,
    COUNT(DISTINCT c.cliente_id) AS total_clientes,
    COUNT(v.venda_id) AS total_vendas,
    AVG(v.valor_total) AS valor_medio_venda
FROM 
    Clientes c
INNER JOIN 
    Vendas v ON c.cliente_id = v.cliente_id
GROUP BY 
    c.estado
HAVING 
    COUNT(v.venda_id) >= 5  -- Apenas estados com 5 ou mais vendas
ORDER BY 
    valor_medio_venda DESC;

-- Explicação do HAVING:
-- - HAVING: Filtra os grupos APÓS a agregação (diferente de WHERE que filtra ANTES)
-- - Neste caso, mostra apenas estados que têm 5 ou mais vendas registradas

-- =====================================================
-- Query 3: Produto com Maior Taxa de Devolução
-- =====================================================

SELECT 
    p.produto_id,
    p.nome_produto,
    p.categoria,
    COUNT(DISTINCT v.venda_id) AS total_vendas,
    COALESCE(SUM(v.quantidade), 0) AS quantidade_vendida,
    COALESCE(COUNT(DISTINCT d.devolucao_id), 0) AS total_devolucoes,
    COALESCE(SUM(d.quantidade_devolvida), 0) AS quantidade_devolvida,
    ROUND(
        (COALESCE(SUM(d.quantidade_devolvida), 0) * 100.0) / 
        NULLIF(SUM(v.quantidade), 0), 
        2
    ) AS taxa_devolucao_percentual
FROM 
    Produtos p
INNER JOIN 
    Vendas v ON p.produto_id = v.produto_id
LEFT JOIN 
    Devolucoes d ON p.produto_id = d.produto_id
GROUP BY 
    p.produto_id, p.nome_produto, p.categoria
HAVING 
    COUNT(DISTINCT v.venda_id) > 0  -- Apenas produtos que foram vendidos
ORDER BY 
    taxa_devolucao_percentual DESC;

-- Explicação:
-- - INNER JOIN: Une Produtos com Vendas (apenas produtos vendidos)
-- - LEFT JOIN: Une com Devoluções (inclui produtos sem devoluções)
-- - GROUP BY: Agrupa por produto para calcular estatísticas
-- - HAVING: Filtra apenas produtos que foram vendidos
-- - COALESCE: Substitui NULL por 0 para produtos sem devoluções
-- - NULLIF: Evita divisão por zero
-- - Taxa de devolução = (quantidade devolvida / quantidade vendida) * 100

-- Versão 2: Usando SUBQUERY para encontrar o produto com MAIOR taxa
SELECT 
    produto_id,
    nome_produto,
    categoria,
    total_vendas,
    quantidade_vendida,
    total_devolucoes,
    quantidade_devolvida,
    taxa_devolucao_percentual
FROM (
    SELECT 
        p.produto_id,
        p.nome_produto,
        p.categoria,
        COUNT(DISTINCT v.venda_id) AS total_vendas,
        SUM(v.quantidade) AS quantidade_vendida,
        COALESCE(COUNT(DISTINCT d.devolucao_id), 0) AS total_devolucoes,
        COALESCE(SUM(d.quantidade_devolvida), 0) AS quantidade_devolvida,
        ROUND(
            (COALESCE(SUM(d.quantidade_devolvida), 0) * 100.0) / 
            NULLIF(SUM(v.quantidade), 0), 
            2
        ) AS taxa_devolucao_percentual
    FROM 
        Produtos p
    INNER JOIN 
        Vendas v ON p.produto_id = v.produto_id
    LEFT JOIN 
        Devolucoes d ON p.produto_id = d.produto_id
    GROUP BY 
        p.produto_id, p.nome_produto, p.categoria
    HAVING 
        COUNT(DISTINCT v.venda_id) > 0
) AS produtos_com_taxa
ORDER BY 
    taxa_devolucao_percentual DESC
LIMIT 1;

-- Explicação da subquery:
-- - A SUBQUERY (dentro dos parênteses) calcula todas as estatísticas
-- - A query externa seleciona da SUBQUERY e ordena pelo resultado
-- - LIMIT 1: Retorna apenas o produto com a maior taxa
-- - Esta estrutura demonstra o uso de subqueries para queries complexas

-- Versão 3: Query com múltiplas subqueries (demonstração avançada)
SELECT 
    p.produto_id,
    p.nome_produto,
    p.categoria,
    vendas_stats.total_vendido,
    devolucao_stats.total_devolvido,
    ROUND(
        (devolucao_stats.total_devolvido * 100.0) / 
        NULLIF(vendas_stats.total_vendido, 0), 
        2
    ) AS taxa_devolucao_percentual
FROM 
    Produtos p
INNER JOIN (
    -- subquery 1: Calcula total vendido por produto
    SELECT 
        produto_id,
        SUM(quantidade) AS total_vendido
    FROM 
        Vendas
    GROUP BY 
        produto_id
) AS vendas_stats ON p.produto_id = vendas_stats.produto_id
LEFT JOIN (
    -- subquery 2: Calcula total devolvido por produto
    SELECT 
        produto_id,
        SUM(quantidade_devolvida) AS total_devolvido
    FROM 
        Devolucoes
    GROUP BY 
        produto_id
) AS devolucao_stats ON p.produto_id = devolucao_stats.produto_id
WHERE 
    devolucao_stats.total_devolvido IS NOT NULL  -- Apenas produtos com devoluções
ORDER BY 
    taxa_devolucao_percentual DESC
LIMIT 1;

-- Explicação das múltiplas subqueries:
-- - Primeira subquery: Calcula vendas por produto de forma independente
-- - Segunda subquery: Calcula devoluções por produto de forma independente
-- - As subqueries são usadas como tabelas temporárias no JOIN
-- - Esta abordagem modulariza a lógica e facilita manutenção
-- - WHERE filtra apenas produtos que tiveram devoluções

