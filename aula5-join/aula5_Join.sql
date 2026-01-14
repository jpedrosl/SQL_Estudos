create table clientes (
cliente_id serial primary key,
nome varchar(100) not null,
idade int not null
);

create table pedidos (
pedido_id serial primary key,
cliente_id int references clientes(cliente_id),
valor decimal(10,2),
data_pedido date default current_date
);

insert into clientes (nome, idade) values
('Alice Silva', 30),
('Bruno Costa', 25),
('Carla Diaz', 28),
('Daniel Souza', 35),
('Eva Mendes', 22);

insert into pedidos (cliente_id, valor, data_pedido) values
(1, 150.00, '2024-01-15'),
(2, 200.00, '2024-01-16'),
(1, 300.00, '2024-01-17'),
(3, 250.00, '2024-01-18'),
(null, 400.00, '2024-01-19'),
(7, null, '2024-01-20');


