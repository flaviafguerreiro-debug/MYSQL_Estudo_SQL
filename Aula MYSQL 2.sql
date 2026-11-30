USE db_vendas;

-- visualizar todas as tabelas que tenho 
SHOW TABLES;

-- visualizar qual o tipo de dado de cada tabela 
DESCRIBE dim_loja;

SELECT * FROM dim_loja;

-- visualizar apenas nome e cidade
SELECT nome_loja, cidade FROM dim_loja;

-- visualização de umacondição 
SELECT * FROM dim_loja WHERE cidade =  'São Paulo';


SELECT @@collation_database;

-- visualizar em ordem crescente 
SELECT * FROM dim_loja WHERE cidade =  'São Paulo' ORDER BY canal ASC;

-- visualizar em ordem decrescente 
SELECT * FROM dim_loja WHERE cidade =  'São Paulo' ORDER BY canal DESC;

-- selecionar somente 5 linhas 
SELECT * FROM fato_vendas LIMIT 5;

DESCRIBE dim_produtos;

-- para aumentar + 10  no valor do produto pode ser feito das duas formas ( no segundo com apelido)
Select nome_produto, custo + 10  FROM dim_produto LIMIT 5;
Select nome_produto, custo + 10 AS custo_mais_dez  FROM dim_produto LIMIT 5;

-- para aumentar +10 nos valores a cima de 500
Select nome_produto, custo, custo + 10 AS custo_mais_dez  FROM dim_produto 
WHERE (custo +10) > 500
LIMIT 50;

-- para DIMINUIR  +10 nos valores a cima de 500
Select nome_produto, custo, custo + 10 AS custo_mais_dez  FROM dim_produto 
WHERE (custo +10) < 500
LIMIT 50;


-- PARA DIVISÃO 
SELECT id_venda, quantidade,
       quantidade / 2   AS divisao,
       quantidade DIV 2 AS divisao_inteira,
       quantidade % 2   AS resto
FROM fato_vendas
LIMIT 5;

-- PARA USAR O DIFERENTE <>
SELECT nome_loja, canal
FROM dim_loja
WHERE canal <> 'Física';

-- OPERADORES LÓGICOS AND(E) OR(OU) NOT(NEGAÇÃO)
-- um (and)e outro 
SELECT * FROM dim_cliente
where estado = 'SP' AND genero = 'Feminino';

-- (or)ou um ou outro
SELECT * FROM dim_cliente
where estado = 'SP' OR estado = 'RJ';


-- negação not 
SELECT * FROM dim_cliente
where NOT estado = 'SP';

-- ordenar por nome do estado de sp ou rj  e por genero feminino /COUNT É FUNÇÃO DE AGREGAÇÃO 
SELECT count(*) FROM dim_cliente
where (estado = 'SP' OR estado = 'RJ' ) and genero = 'Feminino'
ORDER BY nome;

-- INTERVALO DE DADOS  IN (LISTA DE DADOS QUE VOCÊ DEFINIDO) 
SELECT * FROM dim_cliente
WHERE id_cliente IN( 1, 3, 5, 50);

-- INTERVALO DE DADOS  BETWEEN (VOCÊ DEFIDE DENTRO DO INTERVALO QUAL VALOR VAI TRAZER) 
SELECT * FROM dim_cliente
WHERE id_cliente BETWEEN 1 AND 50;

-- NEGAÇÃO DO IN /TRAZ TODAS Q NAO SÃO SELECIONADOS 
SELECT nome_loja, estado
FROM dim_loja
WHERE estado NOT IN ('SP', 'RJ', 'MG');

-- SEM VALOR(IS NULL) /COLUNAS VAZIAS 
SELECT id_venda, id_cliente, valor_total
FROM fato_vendas
WHERE id_cliente IS NULL
LIMIT 5;

-- SÓ VAI TRAZER O ID SE ESTIVER ESCRITO NULO(NULL) NO CAMPO .
SELECT id_venda, id_cliente
FROM fato_vendas
WHERE id_cliente = NULL;


-- LIKE / SÓ FUNCIONA EM CAMPO VARCHAR/ PODE SER PALAVRA INTEIRA OU CIGLA
-- LIKE COM A CIGLA 'MA%' VAI TRAZER QUALQUER COISA QUE COMEÇA MA 
SELECT nome
FROM dim_cliente
WHERE nome LIKE 'Ma%';

-- LIKE COM A CIGLA '%MA%' VAI TRAZER TUDO Q TEM MA NO MEIO 
SELECT nome
FROM dim_cliente
WHERE nome LIKE '%Ma%';


-- LIKE COM A CIGLA '%MA' VAI TRAZER QUALQUER COISA QUE TENHA MA NO FINAL 
SELECT nome
FROM dim_cliente
WHERE nome LIKE '%Ma';

-- VARIAVEL DE LIKE / o _ significa apenas o S + um caracteres
SELECT nome_loja, estado FROM dim_loja
WHERE estado LIKE 'S_'; 

SELECT nome, telefone
FROM dim_cliente
WHERE telefone LIKE '(%'
LIMIT 5;


