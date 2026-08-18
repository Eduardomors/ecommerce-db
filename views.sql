-- ============================================
-- VIEWS
-- ============================================

-- View: resumo de cada produto (vendas + avaliações)
CREATE OR REPLACE VIEW vw_resumo_produtos AS
SELECT 
    p.id,
    p.nome,
    cat.nome AS categoria,
    p.preco,
    p.estoque,
    COALESCE(vendas.total_vendido, 0) AS total_vendido,
    COALESCE(vendas.receita, 0) AS receita_gerada,
    COALESCE(avs.media_nota, 0) AS media_nota,
    COALESCE(avs.total_avaliacoes, 0) AS total_avaliacoes
FROM produtos p
JOIN categorias cat ON cat.id = p.categoria_id
LEFT JOIN (
    SELECT 
        ip.produto_id,
        SUM(ip.quantidade) AS total_vendido,
        SUM(ip.subtotal) AS receita
    FROM itens_pedido ip
    JOIN pedidos ped ON ped.id = ip.pedido_id
    WHERE ped.status != 'cancelado'
    GROUP BY ip.produto_id
) vendas ON vendas.produto_id = p.id
LEFT JOIN (
    SELECT 
        produto_id,
        ROUND(AVG(nota), 1) AS media_nota,
        COUNT(*) AS total_avaliacoes
    FROM avaliacoes
    GROUP BY produto_id
) avs ON avs.produto_id = p.id
WHERE p.ativo = TRUE;


-- View: perfil de cada cliente
CREATE OR REPLACE VIEW vw_perfil_clientes AS
SELECT 
    c.id,
    c.nome,
    c.email,
    COUNT(DISTINCT p.id) AS total_pedidos,
    COALESCE(SUM(CASE WHEN p.status != 'cancelado' THEN p.valor_total ELSE 0 END), 0) AS total_gasto,
    COALESCE(
        ROUND(AVG(CASE WHEN p.status != 'cancelado' THEN p.valor_total END), 2),
        0
    ) AS ticket_medio,
    MAX(p.criado_em) AS ultimo_pedido
FROM clientes c
LEFT JOIN pedidos p ON p.cliente_id = c.id
GROUP BY c.id, c.nome, c.email;


-- View: dashboard geral
CREATE OR REPLACE VIEW vw_dashboard AS
SELECT 
    (SELECT COUNT(*) FROM clientes) AS total_clientes,
    (SELECT COUNT(*) FROM produtos WHERE ativo = TRUE) AS total_produtos,
    (SELECT COUNT(*) FROM pedidos WHERE status NOT IN ('cancelado')) AS total_pedidos,
    (SELECT COALESCE(SUM(valor_total), 0) FROM pedidos WHERE status NOT IN ('cancelado', 'pendente')) AS faturamento_total,
    (SELECT COALESCE(ROUND(AVG(valor_total), 2), 0) FROM pedidos WHERE status NOT IN ('cancelado')) AS ticket_medio,
    (SELECT COUNT(*) FROM produtos WHERE estoque < 10 AND ativo = TRUE) AS produtos_estoque_critico;
