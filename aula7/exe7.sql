                                                         --JOAO PEDRO SOUZA DE LIMA, RAYSSA PERRY, NICOLAS FLORIANO 

create table mercado(
  id_mercado serial primary key,
  endereco varchar(100) not null,
  hora_funcionamento varchar(50) not null,
  telefone int not null
);


create table funcionarios(
id_funcionarios serial primary key,
nome varchar(100) not null,
cpf char(11) unique,
cod_mercado int references mercado(id_mercado)
);


create table produtos (
    id_produto serial primary key,
    nome_produto varchar(20),
    codigo_barras varchar(20),
    categoria varchar(20),
    estoque int default 0 check (estoque >= 0),
    preco numeric(5,2) check (preco > 0)
);

create table clientes(
id_cliente serial primary key,
nome varchar(100) not null,
endereco_cliente varchar(100),
cod_produtos int references produtos(id_produto)
);


create table vendas (
    id_venda serial primary key,
    id_cliente int references clientes(id_cliente) on delete set null,
    id_funcionario int references funcionarios(id_funcionarios) on delete set null,
    id_mercado int references mercado(id_mercado) default 1,
    data_venda timestamp default current_timestamp,
    total decimal(10,2) default 0,

    forma_pagamento varchar(20) check (forma_pagamento in ('dinheiro', 'cartao', 'pix')),
    status varchar(20) default 'finalizada'
);


create table itens_venda (
    id_item serial,
    id_venda int references vendas(id_venda) on delete cascade,
    id_produto int references produtos(id_produto),
    quantidade int check (quantidade > 0),
    preco_unitario decimal(10,2),
    subtotal decimal(10,2),
    primary key (id_item, id_produto)
);
 drop table itens_venda;insert into vendas (id_cliente, id_funcionario, forma_pagamento) values
(null, 1, 'dinheiro'),
(1, 1, 'cartao'),
(6, 2,'pix'),
(2, 3,'dinheiro'),
(4,4,'pix'),
(3,1,'cartao');

insert into itens_venda (id_item,id_produto,quantidade,preco_unitario)
-- VALUES(1,3,1,3),
-- (2,1,4,15.50),
-- (3,4,5,200,90)
-- (4, 7, 1, .8.9,0)
-- (5, 5, 1, 6.49),, (5, 1, 5, 4.99);
-- 


-- Venda 1
insert into itens_venda (id_venda, id_produto, quantidade, preco_unitario, subtotal) values
(1, 1, 2, 4.99, 9.98),   
(1, 3, 1, 2.99, 2.99),   
(1, 9, 1, 24.90, 24.90); 
select * from itens_venda;
--Venda 2 
insert into itens_venda (id_venda, id_produto, quantidade, preco_unitario, subtotal) values 
(2, 2, 3, 3.49, 10.47),  
(2, 10, 2, 8.99, 17.98);
-- Produtos de Hortifrúti
insert into produtos (nome_produto, codigo_barras, estoque, preco, categoria) VALUES
('Maçã Fuji', '7891000315507', 150, 4.99, 'Hortifruti'),
('Banana Prata', '7891000053500', 200, 3.49, 'Hortifruti'),
('Alface Americana', '7891000142808', 80, 2.99, 'Hortifruti'),
('Tomate Carmem', '7891000063705', 120, 5.99, 'Hortifruti');

-- Produtos de Limpeza
INSERT INTO produtos (nome_produto, codigo_barras, estoque, preco, categoria) VALUES
('Detergente Ypê 500ml', '7891024139501', 45, 1.99, 'Limpeza'),
('Sabão em Pó Omo 1kg', '7891150037802', 30, 18.90, 'Limpeza'),
('Água Sanitaria 1L', '7896094900018', 40, 3.79, 'Limpeza'),
('Desinfetante Pinho', '7891058001125', 55, 6.49, 'Limpeza');


insert into mercado (endereco,hora_funcionamento,telefone)
values('Estrada União Industria','Das 08hrs até ás 22hrs','22351462'); 




insert into funcionarios (nome, cpf )
values, cod_mercado
('nicolas', '18925418390'),
('rayssa', '12315825138'), 1
('pedro', '08935278456'), 1,
('isac', '26394629207'),1,
('P.Diddy', '246782435,161'),
('goleiro bruno','1452672,null4315');
1,




insert into clientes(nome,endereco_cliente)
VALUES ('Jonh Carter','Rua Felipe'),
('Bob Charlton','Castrioto'),
('Julio Aguiar','Rio Janeiro'),
('Isaque Costa','Alto da Serra'),
('Taylor Swift','Meio da Serra'),
('Sadie Sink','Piabeta');


select * from funcionarios

update mercado
set hora_funcionamento = '7h as 22h';


select  nome from funcionarios
join mercado on cod_mercado = id_mercado;


select preco max from produtos;



select 
    p.nome_produto,
    p.categoria,
    sum(iv.quantidade) as total_vendido,
    sum(iv.quantidade * iv.preco_unitario) as valor_total_vendido
from itens_venda iv
join produtos p on iv.id_produto = p.id_produto
group by p.id_produto, p.nome_produto, p.categoria
order by valor_total_vendido desc;






















