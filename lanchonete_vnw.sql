------------------------------------------------------------
-- PROJETO: SISTEMA DE GESTÃO PARA LANCHONETE
-- ESTUDANTE: Andrews Simões
-- DISCIPLINA: Módulo BackEnd VNW (PostgreSQL)
------------------------------------------------------------

------------------------------------------------------------
-- RESET TABLE
-- Ajuda na hora da criação e melhora os testes,
-- permitindo rodar o script várias vezes e sem mais erros.

DROP TABLE IF EXISTS itens_pedido CASCADE;
DROP TABLE IF EXISTS pedidos CASCADE;
DROP TABLE IF EXISTS produtos CASCADE;
DROP TABLE IF EXISTS clientes CASCADE;

-- CRIAÇÃO DA ESTRUTURA (DDL)

CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20)
);

CREATE TABLE produtos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    preco DECIMAL(10, 2) NOT NULL
);

CREATE TABLE pedidos (
    id SERIAL PRIMARY KEY,
    cliente_id INTEGER REFERENCES clientes(id),
    data_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'Pendente' CHECK (status IN ('Pendente', 'Em Preparo', 'Finalizado', 'Cancelado')),
    total DECIMAL(10, 2) DEFAULT 0
);

CREATE TABLE itens_pedido (
    id SERIAL PRIMARY KEY,
    pedido_id INTEGER REFERENCES pedidos(id) ON DELETE CASCADE,
    produto_id INTEGER REFERENCES produtos(id),
    quantidade INTEGER NOT NULL,
    preco_unitario DECIMAL(10, 2) NOT NULL
);

------------------------------------------------------------

-- INSERÇÃO DE DADOS (DML)

INSERT INTO clientes (nome, telefone) VALUES 
('Jeferson VNW', '21988887777'),
('Thaís Simões', '21977776666');

INSERT INTO produtos (nome, descricao, preco) VALUES 
('X-Burguer Especial', 'Carne 180g, queijo, pão brioche', 28.00),
('Batata Frita G', 'Porção de 400g com sal', 18.00),
('Refrigerante Lata', 'Coca-cola 350ml', 7.00);

-- criando um pedido para teste
INSERT INTO pedidos (cliente_id, status, total) VALUES (1, 'Em Preparo', 35.00);

-- adicionando itens ao pedido criado
INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario) VALUES 
(1, 1, 1, 28.00), 
(1, 3, 1, 7.00);

------------------------------------------------------------

-- CONSULTAS (DQL)
-- ver pedidos ativos 
SELECT p.id AS numero_pedido, c.nome AS cliente, p.status
FROM pedidos p
JOIN clientes c ON p.cliente_id = c.id
WHERE p.status != 'Finalizado';

-- ver itens de um pedido específico
SELECT pr.nome AS item, ip.quantidade, ip.preco_unitario
FROM itens_pedido ip
JOIN produtos pr ON ip.produto_id = pr.id
WHERE ip.pedido_id = 1;