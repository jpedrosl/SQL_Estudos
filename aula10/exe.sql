create table funcionarios (
    id_funcionario serial primary key,
    nome varchar(100)not null,
    matricula int unique,
    fk_endereco int references endereco(id_endereco),
    fk_setor int references setor(id_setor)
);

create table endereco(
    id_endereco serial primary key,
    rua varchar(100)not null,
    numero int not null,
    bairro varchar(30),
    cidade varchar(30),
    estado varchar(30)
);

create table setor(
    id_setor serial primary key,
    nome_setor varchar(100)
);

insert into funcionarios (nome, matricula, fk_endereco, fk_setor)
VALUES
('pedro',12345, 1, 1),
('nicolas',54321, 2, 2),
('rayssa',54312, 3, 3);

insert into endereco(bairro,rua,numero, cidade, estado)
VALUES
('quitandinha','rua a','123' ,'petropolis','RJ'),
('centro','rua b','321' ,'petropolis','RJ'),
('bingen','rua c','231' ,'petropolis','RJ');

insert into setor (nome_setor)
VALUES
('TI'),
('almoxarifado'),
('limpeza');

--Crie uma view chamada "relatorio_funcionarios" atrelada a uma consulta que liste o nome do funcionario, o nome do bairro que ele mora e o nome do setor que ele mora
create view relatorio_funcionarios as
select funcionarios.nome as nome_funcionario, setor.nome_setor as nome_setor, endereco.bairro
from funcionarios
join setor on funcionarios.fk_setor = setor.id_setor
join endereco on funcionarios.fk_endereco = endereco.id_endereco;

--Crie uma view chamada "setor_funcionarios" atrelada a uma consulta que liste o nome do funcionario e o nome do setor onde ele trabalha.
create view setor_funcionarios as
select funcionarios.nome as nome_funcionario, setor.nome_setor as nome_setor
from funcionarios
join setor on funcionarios.fk_setor = setor.id_setor


--* Usuário estagiario e dê acesso a ele para apenas usar o SELECT na tabela "setor_funcionarios";
--* Usuário gerente e dê acesso a ele para usar o SELECT e UPDATE na tabela "Funcionarios";
--* Usuário admin e dê acesso a tudo para esse usuário;
create user estagiario with password 'estagiario123';
grant select on setor_funcionarios to estagiario;


create user gerente with password 'gerente123';
grant select, update on funcionarios to gerente


create user admin with password 'admin123';
grant all privileges on database postgres to admin;



