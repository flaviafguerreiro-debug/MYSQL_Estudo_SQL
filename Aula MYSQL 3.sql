USE db_vendas;
SELECT COUNT(*) FROM dim_cliente;

SELECT COUNT(*) AS total_clientes_SP FROM dim_cliente WHERE estado = 'SP';

-- função soma 

SELECT SUM(valor_total) AS receita_total From fato_vendas;

SELECT SUM(valor_total) AS receita_total FROM fato_vendas
Where status_pedido = 'Devolvidos';

-- consultar venda por data 
SELECT SUM(valor_total) AS receita_total FROM fato_vendas
Where status_pedido >= '2025-01-01'
AND data_venda < ' 2026-01-01';

-- calcular a média 

SELECT AVG(valor_total) AS ticket_medio From fato_vendas;

-- para arredondar usar o round

SELECT ROUND(valor_total) AS ticket_medio From fato_vendas;

-- para valor maximo e minimo 

SELECT MAX(valor_total) AS maior_venda, MIN(valor_total) AS menor_venda FROM fato_vendas;

-- contar numeros de clientes sem repitir o mesmo cliente

SELECT COUNT(DISTINCT id_cliente) AS clientes_que_compraram FROM fato_vendas;

-- agrupar quantidade descrecente e crescente ( por estado)

SELECT estado, COUNT(*) AS quantidade_clientes FROM dim_cliente GROUP BY estado ORDER BY quantidade_clientes, estado DESC;
-- crescente 
SELECT estado, COUNT(*) AS quantidade_clientes FROM dim_cliente GROUP BY estado ORDER BY quantidade_clientes, estado DESC, estado ASC;
-- as 5 que mais cresceu 
SELECT estado, COUNT(*) AS quantidade_clientes FROM dim_cliente GROUP BY estado ORDER BY quantidade_clientes, estado DESC, estado ASC LIMIT 5;
-- para consultar a loja que mais teve receita 
SELECT id_loja, SUM(valor_total) AS receita FROM fato_vendas GROUP BY id_loja ORDER BY receita DESC LIMIT 5;

SELECT estado, COUNT(*) AS quantidade_clientes FROM dim_cliente WHERE genero = ' Feminino' AND email<> ' ' 
GROUP BY estado
HAVING COUNT(*) > 15;

-- que da para ver se foi atigindo a meta 
SELECT id_loja, SUM(valor_total) AS receita
FROM fato_vendas
GROUP BY id_loja
HAVING SUM(valor_total) > 300000;



SELECT id_loja, 
CONCAT('R$ ', FORMAT(SUM(valor_total), 2, 'pt_BR')) AS receita
FROM fato_vendas
GROUP BY id_loja
HAVING SUM(valor_total) > 300000;

-- PARA DATA SAIR EM FORMATO BRASILEIRO
SELECT id_produto, DATE_FORMAT(data_venda, '%d/%m/%Y') AS data_venda
FROM fato_vendas
LIMIT 5;

-- PARA COLOCAR OS PONTOS E AS VIRGULAS NOS VALORES 
SELECT id_loja,
CONCAT('R$ ', REPLACE(REPLACE(REPLACE(FORMAT(SUM(valor_total),2),'.', '@'), ',','.'),'@',',')) as receita
FROM fato_vendas
GROUP BY id_loja
HAVING SUM(valor_total) > 300000;




