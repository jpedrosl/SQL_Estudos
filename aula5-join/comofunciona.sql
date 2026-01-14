-- SQLBook: Code
CREATE TABLE Clientes (
    cliente_id INT PRIMARY KEY,
    nome VARCHAR(50)
);

-- Tabela 2: PEDIDOS
CREATE TABLE Pedidos (
    pedido_id INT PRIMARY KEY,
    cliente_id INT, -- Chave estrangeira que referencia a tabela Clientes
    valor DECIMAL(10, 2)
);

-- #############################################
-- 2. INSERÇÃO DE DADOS (CENÁRIO DE TESTE)
-- #############################################

-- Clientes:
-- C1 e C2: Têm pedidos correspondentes.
-- C3: Cliente novo que AINDA NÃO fez pedidos (Sem correspondência na tabela Pedidos).
INSERT INTO Clientes (cliente_id, nome) VALUES
(1, 'Alice Silva'),
(2, 'Bruno Costa'),
(3, 'Carla Diaz');

-- Pedidos:
-- P1 e P2: Têm clientes correspondentes (C1 e C2).
-- P3: Pedido 'órfão' (cliente_id 999), talvez de um cliente que foi excluído ou um erro.
INSERT INTO Pedidos (pedido_id, cliente_id, valor) VALUES
(101, 1, 50.00),
(102, 2, 75.00),
(999, 4, 120.00); -- O cliente_id 4 NÃO existe na tabela Clientes

-- #############################################
-- 3. EXECUÇÃO DOS JOINS (O ENSINAMENTO PRÁTICO)
-- #############################################

-- A) INNER JOIN (O MAIS RESTRITIVO)
-- Retorna APENAS os registros que possuem correspondência em AMBAS as tabelas.
-- Ignora C3 (sem pedido) e P3 (sem cliente).
SELECT
    C.nome AS Cliente,
    P.pedido_id,
    P.valor
FROM
    Clientes C
INNER JOIN
    Pedidos P
ON
    C.cliente_id = P.cliente_id;

-- B) FULL OUTER JOIN (O MAIS ABRANGENTE)
-- Retorna TODOS os registros de AMBAS as tabelas, preenchendo as colunas sem
-- correspondência com NULL.
SELECT
    C.nome AS Cliente,
    P.pedido_id,
    P.valor
FROM
    Clientes C
FULL OUTER JOIN
    Pedidos P
ON
    C.cliente_id = P.cliente_id;