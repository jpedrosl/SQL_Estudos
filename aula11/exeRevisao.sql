create type status_material as enum('ok', 'comprar', 'em analise');
create type setor_funcionario as enum('embalar', 'envase', 'rh', 'gerencia');

create table materiais (
    id_material serial primary key,
    nome_material varchar(100) not null,
    status status_material
);

create table funcionarios(
    id_funcionario serial primary key,
    nome_funcionario varchar(100) not null,
    setor setor_funcionario
);

create table tarefas (
    id_tarefa serial primary key,
    descricao_tarefa varchar(255) not null,
    fk_funcionario int,
    fk_material int,
    
    constraint tarefas_fk_funcionario
        FOREIGN KEY (fk_funcionario) 
        REFERENCES funcionarios(id_funcionario)
        on delete cascade,

    constraint tarefas_fk_material
        FOREIGN KEY (fk_material)
        REFERENCES materiais(id_material)
        on delete cascade
);

insert into materiais (nome_material, status)
values
('Caixa de papelão', 'ok'),
('Fita adesiva', 'comprar'),
('Etiquetas', 'em analise'),
('Plástico bolha', 'ok'),
('Paletes de madeira', 'comprar');

insert into funcionarios (nome_funcionario, setor)
values
('Ana Silva', 'embalar'),
('Bruno Souza', 'envase'),
('Carla Mendes', 'rh'),
('Daniel Costa', 'gerencia'),
('Elisa Ferreira', 'embalar');

insert into tarefas (descricao_tarefa, fk_funcionario, fk_material)
values
('Embalar produtos frágeis', 1, 4),
('Preparar envase de líquidos', 2, 1),
('Recrutamento de novos funcionários', 3, null),
('Planejamento estratégico anual', 4, null),
('Organizar materiais para expedição', 5, 1),
('Verificar estoque de fitas adesivas', 1, 2);

alter table funcionarios
add disponivel bool default(true);

update funcionarios
set setor = 'gerencia'
where setor = 'rh';

delete from funcionarios
where id_funcionario = 5;

select tarefas.descricao_tarefa, funcionarios.nome_funcionario, materiais.nome_material from tarefas
join funcionarios
on tarefas.fk_funcionario = funcionarios.id_funcionario
left join materiais
on tarefas.fk_material = materiais.id_material;

select funcinario.setor_funcionario, count(*) as total_funcionarios from funcionarios
group by setor
order by setor