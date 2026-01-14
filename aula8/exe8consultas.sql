drop table if exists itens_pedido;
drop table if exists pedidos;
drop table if exists clientes;
drop table if exists produtos;

CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    cidade VARCHAR(50),
    estado CHAR(2)
);

CREATE TABLE produtos (
    id_produto SERIAL PRIMARY KEY,
    nome_produto VARCHAR(100),
    categoria VARCHAR(50),
    preco NUMERIC(10, 2)
);

CREATE TABLE pedidos (
    id_pedido SERIAL PRIMARY KEY,
    id_cliente INT REFERENCES clientes(id_cliente),
    data_pedido DATE
);

CREATE TABLE itens_pedido (
    id_item SERIAL PRIMARY KEY,
    id_pedido INT REFERENCES pedidos(id_pedido),
    id_produto INT REFERENCES produtos(id_produto),
    quantidade INT
);


INSERT INTO clientes (nome, cidade, estado) VALUES
('João Silva', 'São Paulo', 'SP'),
('Maria Oliveira', 'Rio de Janeiro', 'RJ'),
('Carlos Souza', 'Belo Horizonte', 'MG'),
('Ana Pereira', 'Curitiba', 'PR'),
('Pedro Santos', 'São Paulo', 'SP'),
('Bruno Lima', 'Salvador', 'BA'),
('Fernanda Costa', 'Recife', 'PE'),
('Roberto Alves', 'Porto Alegre', 'RS'),
('Juliana Martins', 'Campinas', 'SP'),
('Marcos Rocha', 'Manaus', 'AM'),
('Patrícia Gomes', 'Fortaleza', 'CE'),
('Lucas Mendes', 'São Paulo', 'SP'),
('Sofia Ribeiro', 'Rio de Janeiro', 'RJ'),
('André Neves', 'Belo Horizonte', 'MG'),
('Larissa Dias', 'Curitiba', 'PR'),
('CLIENTE SEM COMPRA 1', 'Osasco', 'SP'),
('CLIENTE SEM COMPRA 2', 'Niterói', 'RJ'),
('CLIENTE FANTASMA', 'Vitória', 'ES');

INSERT INTO produtos (nome_produto, categoria, preco) VALUES
('Notebook Dell', 'Informática', 3500.00),
('Mouse Gamer', 'Acessórios', 150.00),
('Teclado Mecânico', 'Acessórios', 300.00),
('Monitor 24pol', 'Informática', 1200.00),
('Cadeira Gamer', 'Móveis', 800.00),
('Headset RGB', 'Acessórios', 250.00),
('Smartphone Samsung', 'Telefonia', 2000.00),
('iPhone 13', 'Telefonia', 5000.00),
('Tablet Galaxy', 'Informática', 1500.00),
('Carregador Portátil', 'Acessórios', 100.00),
('Webcam HD', 'Informática', 250.00),
('Impressora Laser', 'Escritório', 1200.00),
('Papel A4', 'Escritório', 25.00),
('Caixa de Som JBL', 'Áudio', 400.00),
('PRODUTO NUNCA VENDIDO (Drone)', 'Eletrônicos', 4500.00),
('PRODUTO TESTE (Cabo Velho)', 'Acessórios', 10.00);

INSERT INTO pedidos (id_cliente, data_pedido) VALUES
(1, '2023-10-01'),
(2, '2023-10-02'),
(1, '2023-10-05'),
(3, '2023-10-06'),
(4, '2023-10-10'),
(6, '2023-11-01'),
(7, '2023-11-02'),
(8, '2023-11-03'),
(6, '2023-11-05'),
(9, '2023-11-06'),
(10, '2023-11-08'),
(6, '2023-11-10'),
(11, '2023-11-12'),
(12, '2023-11-15'),
(NULL, '2023-11-20'); 

INSERT INTO itens_pedido (id_pedido, id_produto, quantidade) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 4, 2),
(3, 2, 1),
(3, 6, 1),
(4, 5, 1),
(5, 1, 1),
(5, 3, 1),
(6, 7, 1),
(6, 10, 2),
(7, 8, 1),
(8, 14, 1),
(9, 7, 1),
(10, 13, 10),
(11, 12, 1),
(12, 9, 1),
(13, 11, 1),
(14, 7, 1),
(15, 10, 1);

 ---- 1. Listar tudo de produtos para os produtos que tem o preço menor que 500 reais
-- (resultado deve retornar 8 linhas)
-- [select simples com filtro]
select * from produtos where preco > 500

-- 2. Qual o valor total de todos os produtos que estão no estoque?
-- (resultado deve ser 21185,00)
-- [select com somatório]
-- ...existing code...
select sum(preco) as total_estoque from produtos;

-- 3. Listar o nome das categorias e a quantidade de produtos para cada uma das categorias
-- (resultado deve retornar 7 linhas)
-- [select com count e com agrupamento]
select categoria, count(*) from produtos --ou count(categoria)
group by categoria;


-- 4. Listar o nome dos cliente e data dos pedidos que ele fez
-- (resultado deve retornar 14 linhas)
-- [select com 1 join]
select nome, data_pedido from clientes
join pedidos on clientes.id_cliente = pedidos.id_pedido



-- 5. Nome dos clientes que ainda não tem nenhum pedido
-- (resultado deve retornar 7 linhas)
-- [select com 1 left join e filtro]
select nome from clientes 
left join pedidos on pedidos.id_cliente = clientes.id_cliente  --a tabela do from é sempre a da esquerda 
where id_pedido is null



-- 6. Listar as categorias, a quantidade de produto vendido em cada categoria e o valor total vendido de cada categoria ordenado pelo valor total do maior pro menor
-- (resultado deve retornar 6 linhas)
-- [1 select com 2 somatários, 1 join, agrupamento e ordenação]
select p.categoria, sum(ip.quantidade) as qtd_vendida, sum(ip.quantidade * p.preco) as valor_total_vendido
from produtos p
join itens_pedido ip on p.id_produto = ip.id_produto
group by p.categoria
order by valor_total_vendido desc;



-- 7. Listar o nome do cliente e o total que ele já gastou na loja ordenado pelo total do maior para o menor
-- (resultado deve retornar 11 linhas)
-- [1 select com somatório, 3 joins, agrupamento e ordenação]
select c.nome,
       sum(ip.quantidade * p.preco) as total_gasto
from clientes c
join pedidos pe   on c.id_cliente = pe.id_cliente
join itens_pedido ip on pe.id_pedido = ip.id_pedido
join produtos p   on ip.id_produto = p.id_produto
group by c.nome
order by total_gasto desc; 



