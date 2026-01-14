create table funcionarios(
    id_funcionario serial primary key,
    nome varchar(100) not null,
    salario numeric(10,2) not null check (salario > 0)
);

create table historico_funcionarios(
    id_historico serial primary key,
    fk_funcionario int not null references funcionarios(id_funcionario),
    data_alteracao timestamp default now(),
    salario_anterior numeric(10,2) not null,
    novo_salario numeric(10,2) not null
);

insert into funcionarios (nome, salario)
VALUES
('nicolas floriano', 20000.00),
('rayssa',1512.00 );



create or replace trigger aumento_salario
after update on funcionarios
for each row
execute function modificar_salario();

create or replace function modificar_salario()
returns trigger as $$
    begin
        insert into historico_funcionarios (fk_funcionario, salario_anterior, novo_salario)
        values (new.id_funcionario, old.salario, new.salario);
    
    return new;
    end;
$$ language plpgsql;


update funcionarios
set salario = 50000.00
where id_funcionario = 1;