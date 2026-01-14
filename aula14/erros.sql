--DROP TABLE alunos cascade;
CREATE TABLE alunos (
    id INTEGER PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    idade INT,
    email VARCHAR(150) UNIQUE,
    data_matricula DATE DEFAULT NOW()
);

--TRUNCATE alunos;
INSERT INTO alunos (id, nome, idade, email, data_matricula) VALUES
(1, 'Ana Silva', 20, 'ana@email.com', '10/01/2026'),
(2, 'Bruno Souza', 22, 'bruno@email.com', '15/02/2026'),
(3, 'Carlos Lima', 19, 'carlos@email.com', '20/03/2026');

INSERT INTO alunos (id, nome, idade)
VALUES (4, 'Daniela Rocha', 21);


SELECT nome, idade FROM alunos;

SELECT * FROM alunos;

SELECT nome, idade
FROM alunos
WHERE idade = 18;

SELECT COUNT(email)
FROM alunos
WHERE email is NULL;