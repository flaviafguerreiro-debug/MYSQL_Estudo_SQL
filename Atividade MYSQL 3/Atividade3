

USE vendas_lab2_db;

SELECT * FROM pedidos;
SELECT * FROM clientes;
SELECT * FROM produtos;

SELECT 
    p.id_pedido,
    p.id_produto,
    p.quantidade,
    p.total
FROM pedidos p
JOIN produtos pr ON p.id_produto = pr.id_produto
WHERE pr.preco > 25;

SELECT 
    c.nome_cliente,
    SUM(p.quantidade) AS quantidade_total
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente
GROUP BY c.id_cliente, c.nome_cliente
ORDER BY quantidade_total DESC;

SELECT 
    pr.nome_produto,
    SUM(p.total) AS total_vendas,
    CASE 
        WHEN SUM(p.total) > 300 THEN 'Receita Alta'
        ELSE 'Receita Baixa'
    END AS categoria_receita
FROM produtos pr
JOIN pedidos p ON pr.id_produto = p.id_produto
GROUP BY pr.id_produto, pr.nome_produto;

SELECT 
    c.nome_cliente,
    COUNT(p.id_pedido) AS total_pedidos
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente
WHERE p.data_pedido >= '2023-12-01' 
  AND p.data_pedido <= '2023-12-31'
  AND p.total > 100
GROUP BY c.id_cliente, c.nome_cliente
HAVING COUNT(p.id_pedido) >= 2;

SELECT 
    p.id_pedido,
    SUBSTRING(c.nome_cliente, 1, 3) AS nome_cliente_abreviado,
    pr.nome_produto,
    p.total
FROM pedidos p
JOIN clientes c ON p.id_cliente = c.id_cliente
JOIN produtos pr ON p.id_produto = pr.id_produto;

SELECT 
    LOWER(pr.nome_produto) AS nome_produto_minusculo,
    SUM(p.quantidade) AS quantidade_total_pedida
FROM pedidos p
JOIN produtos pr ON p.id_produto = pr.id_produto
GROUP BY pr.id_produto, pr.nome_produto
ORDER BY nome_produto_minusculo ASC;
