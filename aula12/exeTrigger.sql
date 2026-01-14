create table produtos(
    id_produto serial primary key,
    nome varchar(50) not null,
    estoque int not null check (estoque >= 0),
    preco numeric(7,2) not null check (preco>=0)
);

create table vendas (
    id_vendas serial primary key,
    data_venda timestamp default now(), --precisa abrir e feixar ()
    fk_produto int not null references produtos(id_produto),
    quantidade int not null check (quantidade >0),
    valor_total numeric(9,2) not null check(valor_total>0)
);

insert into produtos (nome, estoque, preco)
VALUES
('Camiseta', 100, 29.90),
('Calça Jeans', 50, 99.90),
('Tênis Esportivo', 30, 149.90);



--CRIAR TRIGGER
create or replace trigger atualizar_estoque
after insert on vendas
for each row 
execute function descontar_estoque(); -- sempre que algo é uma função, precisa dos ()

create or replace function descontar_estoque()
returns trigger as $$
 begin
 update produtos
 set estoque = estoque - new.quantidade
 where id_produto = new.fk_produto;

return new;
 end;
$$ language plpgsql

--TESTAR A TRIGGER
insert into vendas (fk_produto, quantidade, valor_total)
VALUES
(1, 2, 59.80);
