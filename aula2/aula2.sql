create table autor (
    id_autor serial primary key,
    nome varchar(100) not null,
    nacionalidade varchar(50),
    data_nascimento date

);create table livro (
    id_livro serial primary key,
    titulo varchar(200) not null,
    genero varchar(50)not null,
    ano_publicacao int not null,
    id_autor integer references autor(id_autor)
);

insert into livro (titulo, genero, ano_publicacao, id_autor) 
values
('Dom Casmurro', 'Romance', 1899, 1),
('O Alquimista', 'Ficção', 1988, 2),
('1984', 'Distopia', 1949, 3),
('Cem Anos de Solidão', 'Realismo Mágico', 1967, 4),
('O Senhor dos Anéis', 'Fantasia', 1954, 5);

insert into autor (nome, nacionalidade, data_nascimento)
values
('Machado de Assis', 'Brasileira', '1839-06-21'),
('Paulo Coelho', 'Brasileira', '1947-08-24'),
('George Orwell', 'Britânica', '1903-06-25'),
('Gabriel García Márquez', 'Colombiana', '1927-03-06'),
('J.R.R. Tolkien', 'Britânica', '1892-01-03');









