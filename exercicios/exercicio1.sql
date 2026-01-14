-- SQLBook: Code
                                                                          -- Nicolas floriano e Joao Pedro souza de Lima
create table salas (
id_sala serial primary key,
numero_sala int not null,
capacidade int not null
);


create table sessoes (
id_sessao serial primary key,
id_filme int references filmes(id_filme),
id_salas int references salas (id_sala),
horario varchar(20) not null,
preco decimal(10,2) not null check (preco > 0)
);
-- SQLBook: Code

create table filmes (
id_filme serial primary key,
titulo varchar(80) not null,
duracao_minutos int not null,
classificacao varchar(5) not null,
status varchar(20)  
);


insert into filmes (titulo, duracao_minutos, classificacao) -- inseindo os dados da tabela filmes
VALUES ('O grande soldador',67,'8'),
('A procura da felicidade',70,'10' ),
('Vingadore Ultimato',170,'8');



insert into salas (numero_sala, capacidade) -- inserindo os dados da tabela salas
values 
(1, 100),
(2, 150),
(3, 200);



insert into sessoes (id_filme, id_salas, horario, preco) -- inserindo os dados da tabela sessoes
values
(1, 1, '14:00', 20.00),
(2, 2, '16:00', 25.00),
(3, 3, '18:00', 30.00);


--consultas
select * from sessoes s ; --consultar todas as sessoes

select * from salas s ; --consultar todas as salas

select * from  filmes where titulo = titulo ; --consultar todos os filmes
select * from duracao_minutos d ; --consultar duracao dos filmes

select * from filmes where duracao_minutos > 120 --Listar filmes com duração maior que 120 minutos.

select * from sessoes where id_salas  = 1


order by sessoes;

--count 
--limit 






















