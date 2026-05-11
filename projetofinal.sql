-- ======================================================
-- ETAPA 2: CRIAÇÃO DO BANCO
-- ======================================================
DROP DATABASE IF EXISTS loja_virtual;
CREATE DATABASE loja_virtual;
USE loja_virtual;

-- ======================================================
-- ETAPA 3: CRIAÇÃO DAS TABELAS
-- ======================================================

CREATE TABLE clientes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    telefone VARCHAR(20)
);

CREATE TABLE categorias (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE produtos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2),
    estoque INT,
    categoria_id INT,
    FOREIGN KEY (categoria_id) REFERENCES categorias(id)
);

CREATE TABLE pedidos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    data_pedido DATE,
    cliente_id INT,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

CREATE TABLE itens_pedido (
    pedido_id INT,
    produto_id INT,
    quantidade INT,
    PRIMARY KEY (pedido_id, produto_id),
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
    FOREIGN KEY (produto_id) REFERENCES produtos(id)
);

-- ======================================================
-- ETAPA 4: INSERÇÃO DE DADOS (INSERT)
-- ======================================================

-- Categorias
INSERT INTO categorias (nome) VALUES ('Eletrônicos'), ('Roupas'), ('Informática');

-- Clientes
INSERT INTO clientes (nome, email, telefone) VALUES 
('Carlos Silva', 'carlos@gmail.com', '229999999'),
('Ana Souza', 'ana@gmail.com', '228888888'),
('Beatriz Lima', 'beatriz@gmail.com', '117777777'),
('Ricardo Oliveira', 'ricardo@outlook.com', '216666666'),
('Fernanda Costa', 'fernanda@yahoo.com', '315555555');

-- Produtos
INSERT INTO produtos (nome, preco, estoque, categoria_id) VALUES 
('Notebook Pro', 4500.00, 10, 3),
('Mouse Gamer', 150.00, 50, 3),
('Teclado Mecânico', 350.00, 30, 3),
('Smartphone X', 2800.00, 15, 1),
('Fone Bluetooth', 200.00, 40, 1),
('Monitor 24pol', 900.00, 12, 3),
('Camiseta Algodão', 59.90, 100, 2),
('Calça Jeans', 120.00, 60, 2),
('Smartwatch', 600.00, 20, 1),
('Produto Obsoleto', 10.00, 5, 1); -- Este será o ID 10 para o DELETE

-- Pedidos
INSERT INTO pedidos (data_pedido, cliente_id) VALUES 
('2023-10-01', 1), ('2023-10-02', 2), ('2023-10-03', 3), ('2023-10-04', 4), ('2023-10-05', 5);

-- Itens do Pedido (Note que NÃO incluímos o ID 10 aqui)
INSERT INTO itens_pedido (pedido_id, produto_id, quantidade) VALUES 
(1, 1, 1), (1, 2, 2), 
(2, 4, 1), (2, 9, 1),
(3, 7, 3), (3, 8, 1),
(4, 3, 1), (4, 5, 1), -- Alterado para ID 5 para evitar conflito com ID 10
(5, 5, 2), (5, 6, 1);

-- ======================================================
-- ETAPA 6, 7 e 8: ALTERAÇÕES, UPDATES E DELETE
-- ======================================================

-- Alterações de Estrutura
ALTER TABLE clientes ADD cpf VARCHAR(14);
ALTER TABLE produtos MODIFY preco DECIMAL(12,2);
ALTER TABLE clientes RENAME COLUMN telefone TO celular;

-- Atualizações
UPDATE produtos SET preco = 4000.00 WHERE id = 1;
UPDATE produtos SET estoque = 15 WHERE id = 2;

-- Exclusão (Agora funciona porque o ID 10 não tem vínculo em itens_pedido)
DELETE FROM produtos WHERE id = 10; 

-- ======================================================
-- ETAPA 5: CONSULTAS SQL (SELECT)
-- ======================================================

-- 1. Listar todos os clientes
SELECT * FROM clientes;

-- 2. Listar produtos acima de R$100
SELECT * FROM produtos WHERE preco > 100;

-- 3. Ordenar produtos pelo preço decrescente
SELECT * FROM produtos ORDER BY preco DESC;

-- 4. Mostrar pedidos com nome do cliente (JOIN)
SELECT p.id AS Pedido, c.nome AS Cliente, p.data_pedido 
FROM pedidos p
JOIN clientes c ON p.cliente_id = c.id;

-- 5. Mostrar produtos e categorias (JOIN)
SELECT pr.nome AS Produto, cat.nome AS Categoria
FROM produtos pr
JOIN categorias cat ON pr.categoria_id = cat.id;