create table produtos (
	id_produto serial primary key,
	nome varchar(100) not null,
	descricao text,
	codigo_barras varchar(30) unique not null,
	preco numeric(4,1) not null check (preco >= 5),
	estoque integer not null default 0 check (estoque >= 0),
	ativo boolean default true not null,
	criado_em timestamp default now() not null
);

insert into produtos (nome, codigo_barras, preco)
values ('Mouse', '000312554', 59.9),
('Teclado', '000312550', 139.9),
('Monitor', '000312551', 899.9),
('Webcam', '000312552', 39.9),
('Mousepad', '000312553', 69.9);


create table pedido (
	id_pedido serial primary key,
	data_compra date default current_date,
	id_prod integer not null references produtos(id_produto)
);

insert into pedido (id_prod)
values (3),
(2),
(1);

select * from produtos p ;
select nome from produtos p ;
select nome, preco from produtos p ;

select * from produtos p
where preco > 100;



