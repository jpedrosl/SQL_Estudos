create table livros (
id SERIAL primary key,
titulo varchar(100) not null,
autor varchar(80),
ano_publicacao integer,
preco numeric(4,2),
estoque integer default 0
);

insert into livros (titulo, autor, ano_publicacao, preco, estoque) 
values
('O Senhor dos Anéis', 'J.R.R. Tolkien', 1954, 45.90, 12),
('1984', 'George Orwell', 1949, 35.50, 8),
('Dom Casmurro', 'Machado de Assis', 1899, 28.00, 15),
('Harry Potter', 'J.K. Rowling', 1997, 42.00, 20),
('A Revolução dos Bichos', 'George Orwell', 1945, 30.00, 10);

alter table livros
add editora varchar(50);

alter table livros
add categoria varchar(25);

alter table livros
alter column preco type numeric(10,2);

alter table livros
add isbn varchar(20);

alter table livros
drop column isbn;

alter table livros
rename column ano_publicacao to ano;

alter table livros
add desconto numeric(5,2) default 0.00;

update livros
set editora = 'companhia das letras'
where id = 2;

update livros
set desconto = 10.00
where autor = 'George Orwell';

update livros
set preco = 32.90
where titulo = 'Dom Casmurro';

update livros
set categoria = 'Fantasia'
where titulo IN ('O Senhor dos Anéis', 'Harry Potter');

update livros
set estoque = estoque + 5

update livros
set editora = 'nova fronteira'
where autor = 'Machado de Assis';

update livros
set categoria = 'romance'
where autor = 'Machado de Assis';

delete from livros
where id = 3;

delete from livros
where estoque < 10;

delete from livros
where titulo = 'A Revolução dos Bichos';

select * from livros;

select titulo, autor, preco from livros

select * from livros
order by preco desc;












-- #############################################
-- 1. DEFINIÇÃO DA ESTRUTURA (DDL - Data Definition Language)
-- #############################################

-- Comando para criar a tabela 'livros'
CREATE TABLE livros (
    -- Coluna 'id': Chave primária (PRIMARY KEY) e auto-incrementada (SERIAL).
    -- Garante que cada livro terá um identificador único e não nulo.
    id SERIAL PRIMARY KEY,
    -- Coluna 'titulo': Texto de até 100 caracteres. NOT NULL exige que o título seja preenchido.
    titulo VARCHAR(100) NOT NULL,
    -- Coluna 'autor': Texto de até 80 caracteres.
    autor VARCHAR(80),
    -- Coluna 'ano_publicacao': Armazena números inteiros (o ano).
    ano_publicacao INTEGER,
    -- Coluna 'preco': Número decimal com 4 dígitos no total, sendo 2 após a vírgula (ex: 99.99).
    preco NUMERIC(4,2),
    -- Coluna 'estoque': Número inteiro, com valor padrão (DEFAULT) 0, caso não seja especificado.
    estoque INTEGER DEFAULT 0
);

-- #############################################
-- 2. MANIPULAÇÃO DE DADOS (DML - Data Manipulation Language) - INSERÇÃO
-- #############################################

-- Comando para inserir cinco linhas de dados iniciais na tabela 'livros'.
INSERT INTO livros (titulo, autor, ano_publicacao, preco, estoque) 
VALUES
('O Senhor dos Anéis', 'J.R.R. Tolkien', 1954, 45.90, 12),
('1984', 'George Orwell', 1949, 35.50, 8),
('Dom Casmurro', 'Machado de Assis', 1899, 28.00, 15),
('Harry Potter', 'J.K. Rowling', 1997, 42.00, 20),
('A Revolução dos Bichos', 'George Orwell', 1945, 30.00, 10);

-- #############################################
-- 3. DEFINIÇÃO DA ESTRUTURA (DDL) - ALTERAÇÕES
-- #############################################

-- Adiciona uma nova coluna chamada 'editora' com capacidade para 50 caracteres.
ALTER TABLE livros
ADD editora VARCHAR(50);

-- Adiciona uma nova coluna chamada 'categoria' com capacidade para 25 caracteres.
ALTER TABLE livros
ADD categoria VARCHAR(25);

-- Altera o tipo de dados da coluna 'preco' de NUMERIC(4,2) para NUMERIC(10,2).
-- Isso permite armazenar preços com um valor total maior (até 10 dígitos, 2 decimais).
ALTER TABLE livros
ALTER COLUMN preco TYPE NUMERIC(10,2);

-- Adiciona uma coluna 'isbn' (Identificação Padrão Internacional do Livro).
ALTER TABLE livros
ADD isbn VARCHAR(20);

-- Remove (exclui) a coluna 'isbn' que acabou de ser adicionada.
ALTER TABLE livros
DROP COLUMN isbn;

-- Renomeia a coluna 'ano_publicacao' para o nome mais curto 'ano'.
ALTER TABLE livros
RENAME COLUMN ano_publicacao TO ano;

-- Adiciona a coluna 'desconto' com tipo decimal (5 dígitos no total, 2 decimais) e valor padrão 0.00.
ALTER TABLE livros
ADD desconto NUMERIC(5,2) DEFAULT 0.00;

-- #############################################
-- 4. MANIPULAÇÃO DE DADOS (DML) - ATUALIZAÇÕES (UPDATE)
-- #############################################

-- Atualiza a coluna 'editora' para 'companhia das letras' APENAS no livro com ID = 2 ('1984').
UPDATE livros
SET editora = 'companhia das letras'
WHERE id = 2;

-- Aplica um 'desconto' de 10.00 em TODOS os livros cujo 'autor' seja 'George Orwell'.
UPDATE livros
SET desconto = 10.00
WHERE autor = 'George Orwell';

-- Altera o 'preco' do livro com o título 'Dom Casmurro' para 32.90.
UPDATE livros
SET preco = 32.90
WHERE titulo = 'Dom Casmurro';

-- Define a 'categoria' como 'Fantasia' para os livros com os títulos especificados na lista (IN).
UPDATE livros
SET categoria = 'Fantasia'
WHERE titulo IN ('O Senhor dos Anéis', 'Harry Potter');

-- Aumenta o valor da coluna 'estoque' em 5 unidades para TODOS os livros (sem cláusula WHERE).
UPDATE livros
SET estoque = estoque + 5;

-- Define a 'editora' como 'nova fronteira' para todos os livros do 'Machado de Assis'.
UPDATE livros
SET editora = 'nova fronteira'
WHERE autor = 'Machado de Assis';

-- Define a 'categoria' como 'romance' para todos os livros do 'Machado de Assis'.
UPDATE livros
SET categoria = 'romance'
WHERE autor = 'Machado de Assis';

-- #############################################
-- 5. MANIPULAÇÃO DE DADOS (DML) - EXCLUSÃO (DELETE)
-- #############################################

-- Remove o registro (linha) da tabela onde o ID é igual a 3. (Exclui 'Dom Casmurro').
DELETE FROM livros
WHERE id = 3;

-- Remove todos os registros onde o 'estoque' atual for menor que 10 unidades.
DELETE FROM livros
WHERE estoque < 10;

-- Remove o registro cujo 'titulo' é 'A Revolução dos Bichos'.
DELETE FROM livros
WHERE titulo = 'A Revolução dos Bichos';

-- #############################################
-- 6. CONSULTA DE DADOS (DQL - Data Query Language)
-- #############################################

-- Seleciona e exibe TODAS as colunas (*) e TODAS as linhas restantes da tabela 'livros'.
SELECT * FROM livros;

-- Seleciona e exibe APENAS as colunas 'titulo', 'autor' e 'preco' da tabela.
SELECT titulo, autor, preco FROM livros;

-- Seleciona e exibe TODAS as colunas (*), ordenando os resultados pelo 'preco' em ordem decrescente (DESC).
-- O livro mais caro aparecerá primeiro.
SELECT * FROM livros
ORDER BY preco DESC;