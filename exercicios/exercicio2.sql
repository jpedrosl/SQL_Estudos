--- ALUNOS: NICOLAS, RAISSA, JOÃO PEDRO SOUZA

create table alunos1(
id_aluno serial primary key,
nome_aluno varchar (100) not null
);


create table cursos1 (
  id_curso1 serial primary key,
  nome_curso varchar(50)
);




CREATE TABLE matriculas (
  id_matricula SERIAL PRIMARY KEY,
  id_aluno INT NOT NULL REFERENCES alunos1 (id_aluno),
  id_curso INT NOT NULL REFERENCES cursos1 (id_curso1),
  data_matricula DATE DEFAULT current_date
  );



insert into alunos1 (nome_aluno) 
values
('Ana Silva'),
('Bruno Souza'),
('Carla Pereira'),
('Daniel Costa'),
('rayssa viada'),
('nicolas negro'),
('shaulin matador de porco');


insert into  cursos1 (nome_curso, id_aluno)
VALUES('Matemática',1,2),
('Geografia',3,4),
('Biologia',2,5),
('Programação',4,2),
('Inglês',7,2),
('Espanhol',1,3);

drop Table matriculas


INSERT INTO matriculas (id_aluno, id_curso,data_matricula)
VALUES 
  (1, 1, '2025-11-01'),
  (1, 4, '2025-11-02'), 
  (2, 2, '2025-11-03'),
  (2, 5, '2025-11-04'),
  (3, 3, '2025-11-03'),
  (4, 4, '2025-11-02'),
  (5, 5, '2025-11-02'),
  (6, 1, '2025-11-03'),
  (7, 5, '2025-11-02');



SELECT * from alunos1  id_aluno ;

SELECT * from matriculas  id_curso ;








