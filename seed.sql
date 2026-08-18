-- ============================================
-- DADOS DE EXEMPLO
-- ============================================

-- Categorias
INSERT INTO categorias (nome, descricao) VALUES
('Eletrônicos', 'Smartphones, notebooks, acessórios'),
('Livros', 'Livros físicos e digitais'),
('Games', 'Jogos e consoles'),
('Roupas', 'Vestuário masculino e feminino'),
('Casa', 'Itens para casa e decoração');

-- Clientes
INSERT INTO clientes (nome, email, cpf, telefone, data_nascimento) VALUES
('Ana Silva', 'ana.silva@email.com', '12345678901', '11987654321', '1998-03-15'),
('Carlos Souza', 'carlos.souza@email.com', '23456789012', '11976543210', '1995-07-22'),
('Maria Santos', 'maria.santos@email.com', '34567890123', '11965432109', '2000-11-08'),
('Pedro Lima', 'pedro.lima@email.com', '45678901234', '11954321098', '1997-01-30'),
('Julia Oliveira', 'julia.oliveira@email.com', '56789012345', '11943210987', '1999-06-12');

-- Endereços
INSERT INTO enderecos (cliente_id, logradouro, numero, complemento, bairro, cidade, estado, cep, principal) VALUES
(1, 'Rua das Flores', '123', 'Apto 45', 'Centro', 'São Paulo', 'SP', '01001000', TRUE),
(1, 'Av. Paulista', '1000', NULL, 'Bela Vista', 'São Paulo', 'SP', '01310100', FALSE),
(2, 'Rua Augusta', '500', 'Sala 3', 'Consolação', 'São Paulo', 'SP', '01304001', TRUE),
(3, 'Av. Brasil', '2000', NULL, 'Jardim América', 'Rio de Janeiro', 'RJ', '20040020', TRUE),
(4, 'Rua Sergipe', '300', 'Bloco B', 'Savassi', 'Belo Horizonte', 'MG', '30130170', TRUE),
(5, 'Rua XV de Novembro', '80', NULL, 'Centro', 'Curitiba', 'PR', '80020310', TRUE);

-- Produtos
INSERT INTO produtos (nome, descricao, preco, estoque, categoria_id) VALUES
('iPhone 15', 'Apple iPhone 15 128GB', 5499.00, 25, 1),
('Galaxy S24', 'Samsung Galaxy S24 256GB', 4299.00, 30, 1),
('MacBook Air M2', 'Apple MacBook Air M2 8GB RAM 256GB SSD', 8999.00, 10, 1),
('Fone Bluetooth JBL', 'JBL Tune 520BT Bluetooth', 249.90, 50, 1),
('Clean Code', 'Código Limpo - Robert C. Martin', 79.90, 100, 2),
('O Programador Pragmático', 'Andrew Hunt e David Thomas', 89.90, 80, 2),
('Entendendo Algoritmos', 'Aditya Y. Bhargava - Ilustrado', 69.90, 60, 2),
('PS5 Standard', 'PlayStation 5 com leitor de disco', 3999.00, 15, 3),
('Nintendo Switch', 'Console Nintendo Switch OLED', 2299.00, 20, 3),
('God of War Ragnarök', 'Jogo PS5 mídia física', 199.90, 40, 3),
('Camiseta Básica', 'Camiseta algodão premium P/M/G', 59.90, 200, 4),
('Moletom Oversized', 'Moletom unissex com capuz', 149.90, 80, 4),
('Luminária LED', 'Luminária de mesa com 3 temperaturas', 89.90, 35, 5),
('Caneca Programador', 'Caneca cerâmica 350ml - tema dev', 34.90, 120, 5),
('Organizador de Mesa', 'Organizador em MDF para escritório', 69.90, 45, 5);

-- Pedidos
INSERT INTO pedidos (cliente_id, endereco_id, status, valor_total, criado_em) VALUES
(1, 1, 'entregue', 5748.90, '2024-06-10 14:30:00'),
(2, 3, 'entregue', 169.80, '2024-06-12 09:15:00'),
(1, 1, 'enviado', 8999.00, '2024-07-01 16:45:00'),
(3, 4, 'confirmado', 4498.90, '2024-07-15 11:20:00'),
(4, 5, 'pendente', 2498.90, '2024-07-20 08:00:00'),
(5, 6, 'entregue', 329.70, '2024-06-05 13:10:00'),
(2, 3, 'cancelado', 3999.00, '2024-07-10 17:30:00'),
(3, 4, 'entregue', 149.80, '2024-05-20 10:00:00');

-- Itens dos pedidos
INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario) VALUES
-- Pedido 1: iPhone + Fone
(1, 1, 1, 5499.00),
(1, 4, 1, 249.90),
-- Pedido 2: 2 livros
(2, 5, 1, 79.90),
(2, 7, 1, 89.90),
-- Pedido 3: MacBook
(3, 3, 1, 8999.00),
-- Pedido 4: Galaxy + God of War
(4, 2, 1, 4299.00),
(4, 10, 1, 199.90),
-- Pedido 5: Switch + God of War
(5, 9, 1, 2299.00),
(5, 10, 1, 199.90),
-- Pedido 6: 3 camisetas + caneca
(6, 11, 3, 59.90),
(6, 14, 3, 34.90),
-- Pedido 7: PS5 (cancelado)
(7, 8, 1, 3999.00),
-- Pedido 8: 2 livros
(8, 6, 1, 89.90),
(8, 11, 1, 59.90);

-- Avaliações
INSERT INTO avaliacoes (produto_id, cliente_id, nota, comentario) VALUES
(1, 1, 5, 'Celular excelente, câmera incrível!'),
(4, 1, 4, 'Bom custo-benefício, som poderia ser um pouco melhor'),
(5, 2, 5, 'Livro essencial pra quem programa. Mudou minha forma de codar.'),
(7, 2, 4, 'Ótimo pra quem tá começando com algoritmos'),
(3, 1, 5, 'MacBook absurdo, vale cada centavo'),
(2, 3, 4, 'Muito bom, mas esquenta um pouco'),
(10, 3, 5, 'Jogo sensacional, história perfeita'),
(9, 4, 4, 'Console divertido, ideal pra jogar com amigos'),
(11, 5, 3, 'Qualidade ok, nada demais pro preço'),
(14, 5, 5, 'Caneca muito bonita, chegou bem embalada');
