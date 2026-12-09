-- ============================================================
-- BANCO DE DADOS: Loja_Joins
-- NOME: João Vitor Viana Osório - GU3079414
-- ATIVIDADE: LEFT JOIN e RIGHT JOIN
-- ============================================================

-- Criação do banco de dados
CREATE DATABASE IF NOT EXISTS Loja_Joins;
USE Loja_Joins;

-- ------------------------------------------------------------
-- CRIAÇÃO DAS TABELAS E INSERÇÃO DE DADOS
-- ------------------------------------------------------------

-- Tabela Clientes
CREATE TABLE IF NOT EXISTS Clientes (
    id_cliente INT PRIMARY KEY,
    nome VARCHAR(100),
    cidade VARCHAR(50)
);

-- Tabela Funcionarios
CREATE TABLE IF NOT EXISTS Funcionarios (
    id_funcionario INT PRIMARY KEY,
    nome VARCHAR(100),
    cargo VARCHAR(50)
);

-- Tabela Produtos
CREATE TABLE IF NOT EXISTS Produtos (
    id_produto INT PRIMARY KEY,
    nome_produto VARCHAR(100),
    preco DECIMAL(10,2)
);

-- Tabela Pedidos
CREATE TABLE IF NOT EXISTS Pedidos (
    id_pedido INT PRIMARY KEY,
    id_cliente INT,
    id_funcionario INT,
    id_produto INT,
    quantidade INT,
    data_pedido DATE,
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente),
    FOREIGN KEY (id_funcionario) REFERENCES Funcionarios(id_funcionario),
    FOREIGN KEY (id_produto) REFERENCES Produtos(id_produto)
);

-- Inserindo dados (usando INSERT IGNORE para evitar erros caso já existam)
INSERT IGNORE INTO Clientes VALUES
(1, 'Ana Paula', 'Osasco'),
(2, 'Bruno Silva', 'São Paulo'),
(3, 'Carla Mendes', 'Barueri'),
(4, 'Daniel Souza', 'Carapicuíba'),
(5, 'Eduardo Lima', 'Cotia'),
(6, 'Fernanda Alves', 'Osasco'),
(7, 'Gabriel Santos', 'São Paulo');

INSERT IGNORE INTO Funcionarios VALUES
(1, 'Marcos Oliveira', 'Vendedor'),
(2, 'Juliana Costa', 'Vendedor'),
(3, 'Ricardo Almeida', 'Gerente'),
(4, 'Patricia Gomes', 'Vendedor'),
(5, 'Roberto Martins', 'Vendedor');

INSERT IGNORE INTO Produtos VALUES
(1, 'Notebook', 3500.00),
(2, 'Mouse', 80.00),
(3, 'Teclado', 150.00),
(4, 'Monitor', 1200.00),
(5, 'Impressora', 900.00),
(6, 'Webcam', 250.00),
(7, 'Headset', 400.00);

INSERT IGNORE INTO Pedidos VALUES
(101, 1, 1, 1, 2, '2026-01-10'),
(102, 2, 2, 2, 3, '2026-01-11'),
(103, 1, 2, 3, 1, '2026-01-12'),
(104, 3, 1, 4, 2, '2026-01-13'),
(105, 4, 4, 5, 1, '2026-01-14'),
(106, 2, 1, 1, 1, '2026-01-15'),
(107, 5, 2, 6, 2, '2026-01-16'),
(108, 3, 4, 2, 5, '2026-01-17'),
(109, 1, 1, 4, 1, '2026-01-18'),
(110, 4, 2, 3, 2, '2026-01-19');


-- ============================================================
-- EXERCÍCIOS COM LEFT JOIN
-- ============================================================

-- 1. Nome dos clientes e seus números de pedidos (incluindo clientes sem pedidos)
SELECT c.nome, p.id_pedido
FROM Clientes c
LEFT JOIN Pedidos p ON c.id_cliente = p.id_cliente;

-- 2. Nome dos funcionários e números dos pedidos (incluindo funcionários sem pedidos)
SELECT f.nome, p.id_pedido
FROM Funcionarios f
LEFT JOIN Pedidos p ON f.id_funcionario = p.id_funcionario;

-- 3. Todos os produtos cadastrados e números dos pedidos em que foram vendidos (incluindo não vendidos)
SELECT pr.nome_produto, p.id_pedido
FROM Produtos pr
LEFT JOIN Pedidos p ON pr.id_produto = p.id_produto;

-- 4. Nome dos clientes, número do pedido e data do pedido (todos os clientes)
SELECT c.nome, p.id_pedido, p.data_pedido
FROM Clientes c
LEFT JOIN Pedidos p ON c.id_cliente = p.id_cliente;

-- 5. Clientes que não possuem pedidos (LEFT JOIN + WHERE)
SELECT c.nome, p.id_pedido
FROM Clientes c
LEFT JOIN Pedidos p ON c.id_cliente = p.id_cliente
WHERE p.id_pedido IS NULL;

-- 6. Funcionários que nunca atenderam nenhum pedido
SELECT f.nome, p.id_pedido
FROM Funcionarios f
LEFT JOIN Pedidos p ON f.id_funcionario = p.id_funcionario
WHERE p.id_pedido IS NULL;

-- 7. Produtos que nunca foram vendidos
SELECT pr.nome_produto, p.id_pedido
FROM Produtos pr
LEFT JOIN Pedidos p ON pr.id_produto = p.id_produto
WHERE p.id_pedido IS NULL;

-- 8. Nome do cliente, funcionário, produto, quantidade e data (todos os clientes)
SELECT c.nome AS Nome_Cliente, f.nome AS Nome_Funcionario, pr.nome_produto AS Produto, p.quantidade, p.data_pedido
FROM Clientes c
LEFT JOIN Pedidos p ON c.id_cliente = p.id_cliente
LEFT JOIN Funcionarios f ON p.id_funcionario = f.id_funcionario
LEFT JOIN Produtos pr ON p.id_produto = pr.id_produto;


-- ============================================================
-- EXERCÍCIOS COM RIGHT JOIN
-- ============================================================

-- 9. Todos os pedidos realizados e os nomes dos clientes responsáveis (RIGHT JOIN)
SELECT p.id_pedido, c.nome
FROM Pedidos p
RIGHT JOIN Clientes c ON p.id_cliente = c.id_cliente;

-- 10. Todos os clientes e seus pedidos (RIGHT JOIN)
SELECT c.nome, p.id_pedido
FROM Pedidos p
RIGHT JOIN Clientes c ON p.id_cliente = c.id_cliente;

-- 11. Todos os funcionários e pedidos atendidos (RIGHT JOIN)
SELECT f.nome, p.id_pedido
FROM Pedidos p
RIGHT JOIN Funcionarios f ON p.id_funcionario = f.id_funcionario;

-- 12. Todos os produtos cadastrados e pedidos relacionados (RIGHT JOIN)
SELECT pr.nome_produto, p.id_pedido
FROM Pedidos p
RIGHT JOIN Produtos pr ON p.id_produto = pr.id_produto;

-- 13. Somente os produtos que nunca foram vendidos (RIGHT JOIN + WHERE)
SELECT pr.nome_produto, p.id_pedido
FROM Pedidos p
RIGHT JOIN Produtos pr ON p.id_produto = pr.id_produto
WHERE p.id_pedido IS NULL;

-- 14. Nome de todos os clientes, número do pedido, data e quantidade (RIGHT JOIN)
SELECT c.nome, p.id_pedido, p.data_pedido, p.quantidade
FROM Pedidos p
RIGHT JOIN Clientes c ON p.id_cliente = c.id_cliente;

-- 15. Funcionários que nunca atenderam pedidos (RIGHT JOIN + WHERE)
SELECT f.nome, p.id_pedido
FROM Pedidos p
RIGHT JOIN Funcionarios f ON p.id_funcionario = f.id_funcionario
WHERE p.id_pedido IS NULL;

-- 16. Nome de todos os produtos, número do pedido, cliente e quantidade (RIGHT JOIN)
SELECT pr.nome_produto, p.id_pedido, c.nome AS Nome_Cliente, p.quantidade
FROM Pedidos p
RIGHT JOIN Produtos pr ON p.id_produto = pr.id_produto
LEFT JOIN Clientes c ON p.id_cliente = c.id_cliente;


-- ============================================================
-- MAIS ATIVIDADES
-- ============================================================

-- 17. Modificar a Questão 1 para utilizar RIGHT JOIN (mesmo resultado)
-- Original: SELECT c.nome, p.id_pedido FROM Clientes c LEFT JOIN Pedidos p ON c.id_cliente = p.id_cliente;
SELECT c.nome, p.id_pedido
FROM Pedidos p
RIGHT JOIN Clientes c ON p.id_cliente = c.id_cliente;

-- 18. Modificar a Questão 12 para utilizar LEFT JOIN (mesmo resultado)
-- Original: SELECT pr.nome_produto, p.id_pedido FROM Pedidos p RIGHT JOIN Produtos pr ON p.id_produto = pr.id_produto;
SELECT pr.nome_produto, p.id_pedido
FROM Produtos pr
LEFT JOIN Pedidos p ON pr.id_produto = p.id_produto;
