Situação 1:
Cenário: Bilheteria de passagem de Ônibus
Situação problema: Preciso que quando um cliente cancele o seu pedido, o assento do ônibus volte a ficar disponível. 
Identifique qual é o evento que dispara o trigger e qual é a parte automática que precisa fazer sozinho.
(use palavras que digam qual comando vai ser usado, por exemplo: "inserção na tabela....", "atualização de registro na tabela...", "exclusão de registro na tabela ....")
     
     Evento: Exclusão de registro na tabela de pedidos de passagem.
     Automatização: Atualizar o status do assento correspondente na tabela de assentos para 




situação 2
Sistema de controle de estoque
Situação problema: Preciso que quando a quantidade em estoque de um produto seja atualizada para 0, esse produto passe automaticamente a ficar indisponível para venda.
Identifique qual é o evento que dispara o trigger e qual é a parte automática que precisa fazer sozinho.

    evento: Atualização de registro na tabela de produtos.
    automatização: Atualizar o campo de disponibilidade do produto para indisponivel  
    



Situação 3
Cenário: Sistema de funcionários
Situação problema: Preciso que sempre que o salário de um funcionário for alterado, o banco de dados registre automaticamente o salário antigo, o novo salário e a data da alteração em uma tabela de histórico.
Identifique qual é o evento que dispara o trigger e qual é a parte automática que precisa fazer sozinho.


    Evento: Atualização de registro na tabela de funcionários.
    Automatização: Inserir um novo registro na tabela de histórico de salários com o salário antigo, o novo salário e a data da alteração.




Situação 4
Cenário: Sistema de pedidos
Situação problema: Preciso que quando o status de um pedido for alterado para “ENTREGUE”, o sistema salve automaticamente a data de entrega do pedido.
Identifique qual é o evento que dispara o trigger e qual é a parte automática que precisa fazer sozinho.
    
    Evento: Atualização de registro na tabela de pedidos.
    Automatização: Atualizar o campo de data de entrega com a data atual quando o status for alterado para entregue.




Situação 5
Cenário: Sistema de usuários
Situação problema: Preciso que quando o número de tentativas de login de um usuário for atualizado e atingir 3 tentativas ou mais, o usuário seja automaticamente bloqueado no sistema.
Identifique qual é o evento que dispara o trigger e qual é a parte automática que precisa fazer sozinho.