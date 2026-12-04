USE vendas_lab2_db;

-- =====================================================
-- TAREFA 1
-- Pedidos de produtos que custam mais de R$ 25
-- =====================================================

SELECT
    pedidos.id_pedido,
    pedidos.id_produto,
    pedidos.quantidade,
    pedidos.total
FROM pedidos
INNER JOIN produtos
ON pedidos.id_produto = produtos.id_produto
WHERE produtos.preco > 25;


-- =====================================================
-- TAREFA 2
-- Quantidade total de produtos solicitados por cliente
-- =====================================================

SELECT
    clientes.nome_cliente,
    SUM(pedidos.quantidade) AS quantidade_total
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente
GROUP BY clientes.nome_cliente
ORDER BY quantidade_total DESC;


-- =====================================================
-- TAREFA 3
-- Total de vendas por produto e categoria de receita
-- =====================================================

SELECT
    produtos.nome_produto,
    SUM(pedidos.total) AS total_vendas,
    CASE
        WHEN SUM(pedidos.total) > 300 THEN 'Receita Alta'
        ELSE 'Receita Baixa'
    END AS categoria_receita
FROM produtos
INNER JOIN pedidos
ON produtos.id_produto = pedidos.id_produto
GROUP BY produtos.nome_produto;


-- =====================================================
-- TAREFA 4
-- Clientes com pelo menos dois pedidos em dezembro de 2023
-- Cada pedido deve ser maior que R$ 100
-- =====================================================

SELECT
    clientes.nome_cliente,
    COUNT(pedidos.id_pedido) AS total_pedidos
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente
WHERE pedidos.data_pedido >= '2023-12-01'
AND pedidos.data_pedido < '2024-01-01'
AND pedidos.total > 100
GROUP BY clientes.nome_cliente
HAVING COUNT(pedidos.id_pedido) >= 2;


-- =====================================================
-- TAREFA 5
-- Primeiros três caracteres do nome do cliente
-- Nome do produto e valor total do pedido
-- =====================================================

SELECT
    pedidos.id_pedido,
    SUBSTRING(clientes.nome_cliente, 1, 3) AS nome_cliente_abreviado,
    produtos.nome_produto,
    pedidos.total
FROM pedidos
INNER JOIN clientes
ON pedidos.id_cliente = clientes.id_cliente
INNER JOIN produtos
ON pedidos.id_produto = produtos.id_produto;


-- =====================================================
-- TAREFA 6
-- Nome dos produtos em letras minúsculas
-- Quantidade total pedida por produto
-- =====================================================

SELECT
    LOWER(produtos.nome_produto) AS nome_produto_minusculo,
    SUM(pedidos.quantidade) AS quantidade_total_pedida
FROM produtos
INNER JOIN pedidos
ON produtos.id_produto = pedidos.id_produto
GROUP BY produtos.nome_produto
ORDER BY nome_produto_minusculo ASC;