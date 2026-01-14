create table Livros (
   id_livro serial primary key,
   titulo varchar(50),
   editora varchar(50),
   autor varchar(50),
   ano int,
   estoque int,
   disponivel bool
);

insert into Livros (titulo, autor, editora, ano, estoque, disponivel)
values
('Harry Potter e a Pedra Filosofal', 'J.K. Rowling', 'Rocco', 1997, 12, TRUE),
('Harry Potter e a Câmara Secreta', 'J.K. Rowling', 'Rocco', 1998, 10, false),
('O Hobbit', 'J.R.R. Tolkien', 'HarperCollins', 1937, 8, TRUE),
('O Senhor dos Anéis: A Sociedade do Anel', 'J.R.R. Tolkien', 'HarperCollins', 1954, 6, TRUE),
('O Senhor dos Anéis: As Duas Torres', 'J.R.R. Tolkien', 'HarperCollins', 1954, 5, TRUE),
('O Senhor dos Anéis: O Retorno do Rei', 'J.R.R. Tolkien', 'HarperCollins', 1955, 7, TRUE),
('1984', 'George Orwell', 'Companhia das Letras', 1949, 9, false),
('A Revolução dos Bichos', 'George Orwell', 'Companhia das Letras', 1945, 11, TRUE),
('Dom Casmurro', 'Machado de Assis', 'Ática', 1899, 4, TRUE),
('Capitães da Areia', 'Jorge Amado', 'Companhia das Letras', 1937, 10, TRUE),
('O Pequeno Príncipe', 'Antoine de Saint-Exupéry', 'Agir', 1943, 15, false),
('O Código Da Vinci', 'Dan Brown', 'Arqueiro', 2003, 6, TRUE),
('Inferno', 'Dan Brown', 'Arqueiro', 2013, 5, TRUE),
('A Culpa é das Estrelas', 'John Green', 'Intrínseca', 2012, 7, TRUE),
('It: A Coisa', 'Stephen King', 'Suma', 1986, 3, false);


select * from Livros 
where disponivel = true and estoque < 10;

select * from livros where ano between 1940 and 1960
and titulo like 'O%';

select * from livros where autor like '%w%'
and disponivel = true;

select * from livros where editora in ('Rocco', 'Agir','Arqueiro', 'Suma');

