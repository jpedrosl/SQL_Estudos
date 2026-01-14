
 create type plano_status as enum('Basico','Premium');
drop type plano_status;

create table usuarios(
    id_usuario serial primary key,
    nome varchar(70) not null,
    email varchar(70) unique,
    plano plano_status
);


create table filmes(
id_filme serial primary key,
titulo varchar(30) not null,
genero varchar (30)not null,
duracao_minutos int not null check(duracao_minutos > 0 )
);

 create table historico (
id_historico serial primary key,
id_usuario int REFERENCES usuarios(id_usuario),
id_filme int REFERENCES filmes(id_filme),
data_visualizacao timestamp DEFAULT current_timestamp,
avaliacao_total int check(avaliacao_total >=0 and avaliacao_total <=10)
);



INSERT INTO Usuarios (nome, email, plano) VALUES
('Ana Silva', 'ana@email.com', 'Premium'),
('Carlos Souza', 'carlos@email.com', 'Basico'),
('Beatriz Lima', 'bia@email.com', 'Premium'),
('João Pedro', 'jp@email.com', 'Basico'),
('Lucas Mendes', 'lucas@email.com', 'Basico');

INSERT INTO Filmes (titulo, genero, duracao_minutos) VALUES
('Vingadores: Ultimato', 'Ação', 181),
('O Rei Leão', 'Animação', 88),
('Matrix', 'Ficção', 136),
('Lanterna Verde', 'Ação', 114),
('Toy Story', 'Animação', 81),
('Interestelar', 'Ficção', 169);

INSERT INTO Historico (id_usuario, id_filme, data_visualizacao, avaliacao_total) VALUES
(1, 1, '2024-01-10', 5),
(1, 2, '2024-01-12', 4),
(2, 3, '2024-01-15', 5),
(3, 1, '2024-01-20', 5),
(4, 4, '2024-02-01', 1),
(2, 1, '2024-02-05', 4),
(5, 5, '2024-02-10', 5),
(1, 3, '2024-02-11', 5);


update usuarios --diz qual é a tabela
set plano = 'Premium' --sita qual coluna quer modificar
where nome like 'João%';


delete from filmes
where titulo = 'Interestelar'

select nome, titulo, data_visualizacao from usuarios
join historico on usuarios.id_usuario = historico.id_usuario
join filmes on historico.id_filme = filmes.id_filme;


select titulo, count(titulo) from filmes
join historico on filmes.id_filme = historico.id_filme
group by titulo
order by count(titulo) DESC
limit 3

select filmes.id_filme, titulo,round( avg(avaliacao_total)) from historico  --avg = funçao de media/ rpund arredonda/ select mostra oque vc quer 
join filmes on historico.id_filme = filmes.id_filme --group by depois do JOIN
where genero ='Ação' --where sempre apos o join
group by titulo, filmes.id_filme


create view top_3 as --criar visualizaçao e exibir com select 
select titulo, count(titulo) as quantidade_assistida from filmes --as cria apelido
join historico on filmes.id_filme = historico.id_filme
group by titulo
order by count(titulo) DESC
limit 3
 
select * from top_3 -- vizu dp create view

create index idx_filmes_titulo on filmes(titulo) --cria nome do index on + nome da tabela(nome da coluna)
