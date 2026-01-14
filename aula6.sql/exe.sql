-- SQLBook: Code
drop table if exists ingressos;
drop table if exists sessoes;
drop table if exists filmes;
drop table if exists sessoes;



create table filmes (
id_filme serial primary key,
titulo varchar(100) not null,
duracao int not null check (duracao > 0),
ano_publicacao int,
genero varchar(50),
faixa_etaria int
);

create table sessoes (
id_sessoes serial primary key,
cod_filme int not null references filmes(id_filme),
sala varchar (150) not null,
data_hora timestamp not null,
dublado bool not null,
capacidade int not null
);

create table clientes (
id_cliente serial primary key,
nome varchar (100) not null,
data_nascimento date not null,
cpf char(11) unique not null,
email varchar(50) unique
);
create table ingressos (
id_ingresso serial primary key,
preco numeric(5,2) not null check (preco > 0),
cod_sessao int not null references sessoes(id_sessoes),
cod_cliente int references clientes(id_cliente),
data_compra timestamp default current_timestamp,
assento varchar(3) not null
);

insert into filmes ( titulo, duracao, ano_publicacao, genero, faixa_etaria )
values
('Inception', 148, 2010, 'Sci-Fi', 13),
('The Dark Knight', 152, 2008, 'Action', 16),
('Interstellar', 169, 2014, 'Sci-Fi', 10),
('Parasite', 132, 2019, 'Thriller', 16),
('The Godfather', 175, 1972, 'Crime', 18);


insert into clientes ( nome, data_nascimento, cpf)
values
('João Silva', '1990-05-15', '12345678901'),
('Maria Oliveira', '1985-08-22', '13245623418'),
('Pedro Santos', '2000-11-30', '34567890123'),
('Ana Costa', '1995-03-10', '45678901234'),
('Lucas Pereira', '1988-07-25', '56789012345');

insert into sessoes ( cod_filme, sala, data_hora, dublado, capacidade )
values
(1, 'Sala 1', '2024-07-01 19:00:00', false, 100),
(2, 'Sala 2', '2024-07-01 21:00:00', true, 80),
(3, 'Sala 3', '2024-07-02 18:30:00', false, 120),
(4, 'Sala 1', '2024-07-02 20:00:00', true, 100),
(5, 'Sala 2', '2024-07-03 19:30:00', false, 80);

insert into ingressos( preco, cod_sessao, cod_cliente, data_compra, assento)
values
(34, 1, 1, '03/12/2025 16:00:00', 'K11'),
(34, 1, 2, '03/12/2025 16:00:00', 'K12'),
(34, 1, 3, '03/12/2025 16:00:00', 'K13'),
(34, 2, 3, '03/12/2025 16:00:00', 'K15'),
(34, 2, 2, '03/12/2025 16:00:00', 'K20'),
(34, 3, null, '03/12/2025 16:00:00', 'K16');


select * from ingressos where ingressos.cod_cliente is null
--assentos ocupados filme inception
select assento, cod_filme from ingressos
join sessoes on cod_sessao = id_sessoes
join filmes on id_filme = cod_filme
where titulo like '%Inception%'

--nome dos clientes sem ingresso
select nome, id_ingresso from clientes
right join ingressos on cod_cliente = id_cliente
where id_ingresso is null