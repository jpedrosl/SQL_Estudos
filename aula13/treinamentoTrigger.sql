--endereco 
--inserir siglas do estado sempre maiusculas

--evento: inserir os dados do endereco
--automatizar: colocar as letras em maiusculo

create table enderecos(
    id_endereco serial primary key,
    bairro varchar(50),
    estado char(2)
);

insert into enderecos(bairro, estado)
VALUES
('Bingen', 'rj'),
('Centro', 'sp');

--CRIAR TRIGGER
create or replace trigger insercao_endereco --trigger tem o nome mais voltado para o evento
before insert on enderecos --antes de inserir na tabela enderecos
for each row
execute function maximizar_letras(); --sempre que algo é uma função, precisa dos ()

create or replace function maximizar_letras()--nome da funcao é oque a gente quer automatizar
returns trigger as $$
begin
         new.estado = upper(new.estado); --new é o novo valor que vai ser inserido na tabela e upper deixa tudo maiusculo

return new;
end;
$$ language plpgsql