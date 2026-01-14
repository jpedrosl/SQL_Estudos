-- SQLBook: Code
create table alunos (
    
id_aluno serial primary key,
nome varchar (100) not null,
serie_ano integer not null, 
data_nascimento date not null 
);

create table livros (

id_livro serial primary key,
titulo varchar (100) not null,
nome_autor varchar (100) not null,
ano_publicacao integer not null,
genero varchar (100) not null
);

create table emprestimos (

id_emprestimo serial primary key,
data_emprestimo date not null,
data_prevista_devoluçao date not null,
devolucao date,
id_alunos integer not null references alunos (id_aluno),
id_livros integer not null references livros (id_livro)
);

insert into alunos (nome, serie_ano, data_nascimento)
values
('Ana Silva', 5, '2012-03-15'),
('Bruno Souza', 6, '2011-07-22'),
('Carla Mendes', 5, '2012-11-30'),
('Daniel Costa', 7, '2010-05-10'),
('Elisa Ferreira', 6, '2011-09-18');

insert into livros (titulo, nome_autor, ano_publicacao, genero)
values
('O Pequeno Príncipe', 'Antoine de Saint-Exupéry', 1943, 'Ficção'),
('Harry Potter e a Pedra Filosofal', 'J.K. Rowling', 1997, 'Fantasia'),
('A Menina que Roubava Livros', 'Markus Zusak', 2005, 'Drama'),
('O Hobbit', 'J.R.R. Tolkien', 1937, 'Fantasia'),
('1984', 'George Orwell', 1949, 'Distopia');

insert into emprestimos (data_emprestimo, data_prevista_devoluçao, id_alunos, id_livros)
values
('2024-01-10', '2024-01-24', 1, 2),
('2024-01-12', '2024-01-26', 2, 3),
('2024-01-15', '2024-01-29', 3, 1),
('2024-01-18', '2024-02-01', 4, 5),
('2024-01-20', '2024-02-03', 5, 4),
('2024-02-01', '2024-02-15', 1, 3),
('2024-02-05', '2024-02-19', 2, 1),
('2024-02-10', '2024-02-24', 3, 5),
('2024-02-12', '2024-02-26', 4, 2),
('2024-02-15', '2024-03-01', 5, 4),
('2024-03-01', '2024-03-15', 1, 4),
('2024-03-05', '2024-03-19', 2, 5),
('2024-03-10', '2024-03-24', 3, 2),
('2024-03-12', '2024-03-26', 4, 1),
('2024-03-15', '2024-03-29', 5, 3);


select * from alunos a;

select * from livros l

select * from emprestimos e;


select * from livros where genero = 'Fantasia'; 

select * from emprestimos e where id_alunos = 1;

select * from emprestimos e where data_prevista_devoluçao is null;
