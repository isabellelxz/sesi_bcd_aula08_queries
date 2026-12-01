
USE gestao_pedidos;

-- 1. Listando produtos
SELECT id, nome
FROM produto
ORDER BY nome ASC;

-- 2. Produtos mais recentes
SELECT *
FROM produto
ORDER BY id DESC
LIMIT 5;

-- 3. Maiores pedidos
SELECT id, quantidade, valor_unitario
FROM pedido
ORDER BY valor_unitario DESC;

-- 4. Primeiros pedidos
SELECT *
FROM pedido
ORDER BY id DESC
LIMIT 10;

-- 5. Pedidos com nomes dos clientes
SELECT
    pedido.id,
    cliente.nome,
    pedido.quantidade,
    pedido.valor_unitario
FROM pedido
INNER JOIN cliente
ON pedido.id_cliente = cliente.id;

-- 6. Pedidos com nome do produto
SELECT
    pedido.id,
    produto.nome,
    pedido.quantidade,
    pedido.valor_unitario
FROM pedido
INNER JOIN produto
ON pedido.id_produto = produto.id;

-- 7. Pedidos completos
SELECT
    pedido.id,
    cliente.nome AS cliente,
    produto.nome AS produto,
    pedido.quantidade,
    pedido.valor_unitario,
    pedido.subtotal
FROM pedido
INNER JOIN cliente
ON pedido.id_cliente = cliente.id
INNER JOIN produto
ON pedido.id_produto = produto.id;

-- 8. Os 5 pedidos de maior valor
SELECT
    cliente.nome AS cliente,
    produto.nome AS produto,
    pedido.subtotal
FROM pedido
INNER JOIN cliente
ON pedido.id_cliente = cliente.id
INNER JOIN produto
ON pedido.id_produto = produto.id
ORDER BY pedido.subtotal DESC
LIMIT 5;

-- 9. Quantidade de clientes
SELECT COUNT(*) AS quantidade_clientes
FROM cliente;

-- 10. Quantidade de produtos
SELECT COUNT(*) AS quantidade_produtos
FROM produto;

-- 11. Quantidade de pedidos por cliente
SELECT
    cliente.nome,
    COUNT(pedido.id) AS quantidade_pedidos
FROM cliente
LEFT JOIN pedido
ON cliente.id = pedido.id_cliente
GROUP BY cliente.id, cliente.nome;

-- 12. Quantidade de pedidos por produto
SELECT
    produto.nome,
    COUNT(pedido.id) AS quantidade_pedidos
FROM produto
LEFT JOIN pedido
ON produto.id = pedido.id_produto
GROUP BY produto.id, produto.nome
ORDER BY produto.nome ASC;

-- 13. Valor total dos pedidos
SELECT SUM(subtotal) AS valor_total
FROM pedido;

-- 14. Quantidade média por pedido
SELECT AVG(quantidade) AS media_quantidade
FROM pedido;

-- 15. Total vendido por produto
SELECT
    produto.nome,
    SUM(pedido.subtotal) AS total_vendido
FROM produto
INNER JOIN pedido
ON produto.id = pedido.id_produto
GROUP BY produto.id, produto.nome
ORDER BY total_vendido DESC;
