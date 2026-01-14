CREATE TABLE produtos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    preco DECIMAL(10,2),
    estoque_atual INT
);

CREATE TABLE vendas_do_dia (
    id SERIAL PRIMARY KEY,
    id_produto INT,
    quantidade INT,
    data_venda DATE DEFAULT CURRENT_DATE
);

CREATE TABLE historico_vendas (
    id SERIAL PRIMARY KEY,
    produto_nome VARCHAR(100),
    qtd_vendida INT,
    valor_total DECIMAL(10,2),
    data_arquivo DATE DEFAULT CURRENT_DATE
);

CREATE TABLE auditoria_estoque (
    id_produto INT,
    estoque_real INT
);

-- =================================================
-- ========== Inserção dos dados iniciais ==========
-- =================================================

INSERT INTO produtos (nome, preco, estoque_atual) VALUES
('Mouse Gamer', 150.00, 10),
('Teclado Mecânico', 300.00, 5),
('Monitor 24pol', 800.00, 2);

INSERT INTO vendas_do_dia (id_produto, quantidade) VALUES
(1, 2), -- Vendeu 2 Mouses
(3, 1); -- Vendeu 1 Monitor

INSERT INTO auditoria_estoque (id_produto, estoque_real) VALUES
(1, 8), -- O estoque real do Mouse é 8
(2, 5); -- O estoque real do Teclado é 5





--mover os dados de vendas_do_dia para historico_vendas
insert into historico_vendas (produto_nome, qtd_vendida, valor_total)
select nome, quantidade, quantidade * preco from vendas_do_dia
join produtos on vendas_do_dia.id_produto = produtos.id;

--atualizar o campo estoque_atual na tabela produtos utilizando os valores da tabela auditoria_estoque
update produtos
set estoque_atual =auditoria_estoque.estoque_real
from auditoria_estoque
where produtos.id = auditoria_estoque.id_produto;

--Consulta para saber apenas o nome e o preço dos produtos que tiveram saída hoje.
select nome, preco from produtos
where id in (select id_produto from vendas_do_dia
where data_venda = CURRENT_DATE);

--Consulta oposta para saber quais produtos NÃO foram vendidos hoje para fazer uma promoção relâmpago.
select nome, preco from produtos
where id not in (select id_produto from vendas_do_dia
where data_venda = CURRENT_DATE);

--Consulta para listar quais produtos (nome e preço) são considerados "Caros", ou seja, custam mais do que a média de preço de todo o catálogo.
select nome, preco from produtos
where preco > (select avg(preco) from produtos);