-- SQLBook: Code
  
  create table livros(
    id_livro serial primary key,
    nome varchar(30) not null,
    editora varchar(50)
    );

   
    alter table livros 
    add  ebook_link varchar(100);

  alter table livros 
  drop column editora;

  alter table livros
  alter column ebook_link type varchar(150);


alter table livros
rename column ebook_link to livro_digital_link;

 insert into livros (nome)
 values 
('livro A'),
('livro B'),
('livro C');
 
update livros
set livro_digital_link = 'www.google.com'; --ou null para tirar o valor

update livros
set livro_digital_link = 'www.google.com'
where id_livro = 2;

--atualizar o livro C para ter o link x.com

update livros
set livro_digital_link = 'x.com'
where nome = 'livro C';

delete from livros --se rodar puro, apaga tudo
where id_livro = 1; --apaga o livro A
 
 