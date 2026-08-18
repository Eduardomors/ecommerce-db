-- ============================================
-- CONSULTAS E RELATÓRIOS
-- ============================================


-- 1. Produtos mais vendidos (quantidade total)
SELECT 
    p.nome AS produto,
    SUM(ip.quantidade) AS total_vendido,
    SUM(ip.subtotal) AS receita_total
FROM itens_pedido ip
JOIN produtos p ON p.id = ip.produto_id
JOIN pedidos ped ON ped.id = ip.pedido_id
WHERE ped.status != 'cancelado'
GROUP BY p.nome
ORDER BY total_vendido DESC;


-- 2. Faturamento mensal
SELECT 
    TO_CHAR(criado_em, 'YYYY-MM') AS mes,
    COUNT(*) AS total_pedidos,
    SUM(valor_total) AS faturamento,
    ROUND(AVG(valor_total), 2) AS ticket_medio
FROM pedidos
WHERE status NOT IN ('cancelado', 'pendente')
GROUP BY TO_CHAR(criado_em, 'YYYY-MM')
ORDER BY mes;


-- 3. Clientes que mais gastaram
SELECT 
    c.nome,
    c.email,
    COUNT(p.id) AS qtd_pedidos,
    SUM(p.valor_total) AS total_gasto
FROM clientes c
JOIN pedidos p ON p.cliente_id = c.id
WHERE p.status NOT IN ('cancelado')
GROUP BY c.id, c.nome, c.email
ORDER BY total_gasto DESC;


-- 4. Produtos com média de avaliação e quantidade de reviews
SELECT 
    p.nome,
    p.preco,
    ROUND(AVG(a.nota), 1) AS media_nota,
    COUNT(a.id) AS qtd_avaliacoes
FROM produtos p
LEFT JOIN avaliacoes a ON a.produto_id = p.id
GROUP BY p.id, p.nome, p.preco
HAVING COUNT(a.id) > 0
ORDER BY media_nota DESC, qtd_avaliacoes DESC;


-- 5. Receita por categoria
SELECT 
    cat.nome AS categoria,
    COUNT(DISTINCT ip.pedido_id) AS pedidos,
    SUM(ip.quantidade) AS itens_vendidos,
    SUM(ip.subtotal) AS receita
FROM categorias cat
JOIN produtos p ON p.categoria_id = cat.id
JOIN itens_pedido ip ON ip.produto_id = p.id
JOIN pedidos ped ON ped.id = ip.pedido_id
WHERE ped.status != 'cancelado'
GROUP BY cat.nome
ORDER BY receita DESC;


-- 6. Produtos com estoque baixo (menos de 20 unidades)
SELECT 
    nome,
    estoque,
    preco,
    CASE 
        WHEN estoque = 0 THEN 'SEM ESTOQUE'
        WHEN estoque < 10 THEN 'CRÍTICO'
        ELSE 'BAIXO'
    END AS situacao
FROM produtos
WHERE estoque < 20 AND ativo = TRUE
ORDER BY estoque;


-- 7. Pedidos com detalhes completos (JOIN de várias tabelas)
SELECT 
    ped.id AS pedido,
    c.nome AS cliente,
    CONCAT(e.logradouro, ', ', e.numero, ' - ', e.cidade, '/', e.estado) AS endereco,
    ped.status,
    ped.valor_total,
    ped.criado_em,
    STRING_AGG(
        CONCAT(p.nome, ' (x', ip.quantidade, ')'), 
        ', '
    ) AS itens
FROM pedidos ped
JOIN clientes c ON c.id = ped.cliente_id
JOIN enderecos e ON e.id = ped.endereco_id
JOIN itens_pedido ip ON ip.pedido_id = ped.id
JOIN produtos p ON p.id = ip.produto_id
GROUP BY ped.id, c.nome, e.logradouro, e.numero, e.cidade, e.estado, ped.status, ped.valor_total, ped.criado_em
ORDER BY ped.criado_em DESC;


-- 8. Clientes que nunca compraram
SELECT c.nome, c.email, c.criado_em
FROM clientes c
LEFT JOIN pedidos p ON p.cliente_id = c.id
WHERE p.id IS NULL;


-- 9. Subquery: produtos que custam acima da média da categoria
SELECT 
    p.nome,
    p.preco,
    cat.nome AS categoria
FROM produtos p
JOIN categorias cat ON cat.id = p.categoria_id
WHERE p.preco > (
    SELECT AVG(p2.preco)
    FROM produtos p2
    WHERE p2.categoria_id = p.categoria_id
)
ORDER BY cat.nome, p.preco DESC;


-- 10. Taxa de conversão por status
SELECT 
    status,
    COUNT(*) AS quantidade,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM pedidos), 1) AS porcentagem
FROM pedidos
GROUP BY status
ORDER BY quantidade DESC;
