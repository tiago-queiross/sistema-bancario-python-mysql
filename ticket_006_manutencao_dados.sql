update clientes
set renda_mensal = 7500.00, score_credito = 810
where id_cliente = 6;

select * from clientes where id_cliente = 6;

update contas 
set limite_cheque_especial = 1500.00
where id_conta = 1;

select c.nome, ct.numero_conta, ct.saldo, ct.limite_cheque_especial
from clientes as c
inner join contas as ct on c.id_cliente = ct.id_cliente
where ct.id_conta = 1;

update clientes
set renda_mensal = 2600.00, segmento = 'Varejo'
where id_cliente = 3;

select * from clientes
where id_cliente = 3;