-- #############################################
-- ## 1. CRIAÇÃO INICIAL DE USUÁRIOS (ROLES)  ##
-- #############################################

-- Comando para criar o usuário 'pedro' com sua senha.
-- Esta é a primeira etapa para configurar o acesso ao banco de dados.
create user pedro with password 'pedro123';

-- Comando para criar o usuário 'nicolas' com sua senha.
create user nicolas with password 'nicolas123';


-- #######################################################
-- ## 2. CONCESSÃO ESPECÍFICA DE PERMISSÕES (GRANTS)    ##
-- #######################################################

-- **GRANT SELECT**
-- Concede a permissão de LER (consultar) dados da tabela 'filmes' para 'pedro'.
grant select on filmes to pedro;

-- **GRANT CREATE**
-- Concede a permissão para 'nicolas' criar novos objetos (tabelas, views, etc.)
-- DENTRO do banco de dados 'postgres' (geralmente o banco padrão).
grant create on database postgres to nicolas;

-- **MÚLTIPLAS PERMISSÕES EM MÚLTIPLAS TABELAS**
-- Concede as permissões de SELECT (Ler), UPDATE (Atualizar), DELETE (Remover) e
-- INSERT (Inserir) nas tabelas 'filmes' e 'historico' para 'pedro'.
grant select, update, delete, insert on filmes, historico to pedro;

-- Permite que 'pedro' também crie objetos no banco 'postgres'.
grant create on database postgres to pedro;


-- #######################################################
-- ## 3. CONCESSÃO TOTAL (ALL PRIVILEGES)               ##
-- #######################################################

-- **ALL PRIVILEGES em uma Tabela**
-- Concede TODAS as permissões possíveis (SELECT, INSERT, UPDATE, DELETE, etc.)
-- APENAS na tabela 'historico' para 'pedro'.
grant all privileges on historico to pedro;

-- **ALL PRIVILEGES em um Database**
-- Concede TODAS as permissões possíveis em TODO o banco de dados 'postgres' para 'pedro'.
-- (Usar com cautela, pois dá controle total ao usuário neste database).
grant all privileges on database postgres to pedro;


-- #######################################################
-- ## 4. REVOGAÇÃO DE PERMISSÕES (REVOKES)              ##
-- #######################################################

-- **REVOKE DE DML (Manipulação de Dados)**
-- Retira as permissões de UPDATE (Atualizar) e DELETE (Remover)
-- da tabela 'filmes' que haviam sido dadas a 'pedro'.
revoke update, delete on filmes from pedro;

-- **REVOKE DE DDL (Definição de Dados)**
-- Retira a permissão de CREATE (Criar objetos)
-- do banco de dados 'postgres' que havia sido dada a 'pedro'.
revoke create on database postgres from pedro;


-- #######################################################
-- ## 5. COMANDOS DE CONSULTA E ESTRUTURA BÁSICOS       ##
-- #######################################################

-- Consulta (lê) todas as colunas (*) de todos os registros na tabela 'filmes'.
select * from filmes;

-- Consulta (lê) todas as colunas (*) de todos os registros na tabela 'historico'.
-- NOTA: Se o usuário atual não tiver a permissão 'SELECT' nesta tabela, este comando falhará.
select * from historico;

-- Cria um novo banco de dados no servidor chamado 'db_novo'.
create database db_novo;