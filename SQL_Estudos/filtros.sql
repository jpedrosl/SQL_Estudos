
-- #######################################################
-- 🔍 TABELA DE FILTROS E OPERADORES SQL (Cláusula WHERE)
-- #######################################################

-- A cláusula WHERE é usada para filtrar registros e extrair apenas aqueles que satisfazem
-- uma condição especificada.

--
-- 1. OPERADORES DE COMPARAÇÃO (Usados para testar valores)
--

-- IGUAL A (=)
-- Filtra registros onde o preço é exatamente 45.90.
-- SELECT * FROM livros WHERE preco = 45.90;

-- DIFERENTE DE (!= ou <>)
-- Filtra registros onde o autor NÃO é 'George Orwell'.
-- SELECT * FROM livros WHERE autor <> 'George Orwell';
-- SELECT * FROM livros WHERE autor != 'George Orwell';

-- MAIOR QUE (>)
-- Filtra registros onde o ano é estritamente maior que 1950.
-- SELECT * FROM livros WHERE ano > 1950;

-- MENOR QUE (<)
-- Filtra registros onde o estoque é estritamente menor que 10.
-- SELECT * FROM livros WHERE estoque < 10;

-- MAIOR OU IGUAL A (>=)
-- Filtra registros onde o preço é 40.00 ou mais.
-- SELECT * FROM livros WHERE preco >= 40.00;

-- MENOR OU IGUAL A (<=)
-- Filtra registros onde o ano é 1900 ou anterior.
-- SELECT * FROM livros WHERE ano <= 1900;


--
-- 2. FILTROS ESPECIAIS (Usados para testar faixas e padrões)
--

-- INTERVALO (BETWEEN)
-- Filtra registros onde o ano está entre 1950 e 2000 (INCLUSIVE os anos 1950 e 2000).
-- SELECT * FROM livros WHERE ano BETWEEN 1950 AND 2000;

-- PERTENCENTE A UMA LISTA (IN)
-- Filtra registros onde a categoria é 'Fantasia' OU 'Romance'.
-- SELECT * FROM livros WHERE categoria IN ('Fantasia', 'Romance');

-- NÃO PERTENCENTE A UMA LISTA (NOT IN)
-- Filtra registros onde a categoria NÃO é 'Ficção' e NÃO é 'História'.
-- SELECT * FROM livros WHERE categoria NOT IN ('Ficção', 'História');

-- PADRÃO DE TEXTO (LIKE) - Usando % (zero ou mais caracteres)
-- Filtra registros onde o título COMEÇA com 'O Senhor'.
-- SELECT * FROM livros WHERE titulo LIKE 'O Senhor%';
-- Filtra registros onde o autor CONTÉM 'Tolkien' em qualquer posição.
-- SELECT * FROM livros WHERE autor LIKE '%Tolkien%';

-- NÃO PADRÃO DE TEXTO (NOT LIKE)
-- Filtra registros onde o autor NÃO COMEÇA com 'J.K.'.
-- SELECT * FROM livros WHERE autor NOT LIKE 'J.K.%';

-- É NULO (IS NULL)
-- Filtra registros onde o campo 'editora' NÃO possui valor preenchido.
-- SELECT * FROM livros WHERE editora IS NULL;

-- NÃO É NULO (IS NOT NULL)
-- Filtra registros onde o campo 'categoria' possui um valor preenchido.
-- SELECT * FROM livros WHERE categoria IS NOT NULL;


--
-- 3. OPERADORES LÓGICOS (Usados para combinar múltiplas condições)
--

-- E (AND)
-- Filtra registros que satisfazem AMBAS as condições: preço maior que 30.00 E estoque maior que 5.
-- SELECT * FROM livros WHERE preco > 30.00 AND estoque > 5;

-- OU (OR)
-- Filtra registros que satisfazem PELO MENOS UMA das condições: autor é 'Tolkien' OU autor é 'Orwell'.
-- SELECT * FROM livros WHERE autor = 'Tolkien' OR autor = 'Orwell';

-- NÃO (NOT)
-- Nega a condição. Filtra registros onde o preço NÃO é menor que 20.00 (ou seja, é 20.00 ou mais).
-- SELECT * FROM livros WHERE NOT (preco < 20.00);


-- DICA: Use parênteses para agrupar e garantir a ordem correta de avaliação das condições!
-- Exemplo: (Condição A OU Condição B) E Condição C
-- SELECT * FROM livros WHERE (categoria = 'Fantasia' OR categoria = 'Ficção') AND preco > 40.00;