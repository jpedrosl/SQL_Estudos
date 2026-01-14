

create table alunos (
    id serial primary key,
    nome varchar(100) not null,
    nota numeric check (nota <= 10)
);
insert into alunos (nome, nota) 
values
('Ana Silva', 9),
('Bruno Souza', 10),
('Carlos Lima', 8),
('Daniela Rocha', 2),
('Eduardo Mendes',0),
('Fernanda Alves', 7),
('Gabriel Costa', 6),
('Helena Dias', 4),
('Igor Fernandes', 3),
('Juliana Pinto', 5);

--listar alunos que tem a nota maiot do que a media das notas de todos os alunos
select nome, nota
from alunos
where nota > (select avg(nota) from alunos);


