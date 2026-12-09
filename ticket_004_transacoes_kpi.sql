CREATE TABLE transacoes (
    id_transacao INT NOT NULL AUTO_INCREMENT,
    tipo_operacao ENUM('PIX', 'TED', 'Depósito', 'Saque', 'Pagamento') NOT NULL,
    valor DECIMAL(10, 2) NOT NULL,
    data_hora DATETIME NOT NULL,
    id_conta INT NOT NULL,
    PRIMARY KEY (id_transacao),
    FOREIGN KEY (id_conta) REFERENCES contas(id_conta)
) DEFAULT CHARSET = utf8mb4;

INSERT INTO transacoes (tipo_operacao, valor, data_hora, id_conta) VALUES
('PIX', 450.00, '2026-12-09 08:15:00', 1),
('TED', 12000.00, '2026-12-09 09:05:00', 2),
('Pagamento', 180.50, '2026-12-09 09:30:00', 3),
('PIX', 35000.00, '2026-12-09 09:45:00', 4),
('Saque', 200.00, '2026-12-09 10:00:00', 5),
('Depósito', 1500.00, '2026-12-09 10:12:00', 6),
('PIX', 890.00, '2026-12-09 10:20:00', 1),
('PIX', 18500.00, '2026-12-09 10:35:00', 4);

select
tipo_operacao,
count(*) as qtd_operacoes,
sum(valor) as total_movimentado
from transacoes
group by tipo_operacao
order by total_movimentado desc;

select c.nome, ct.numero_conta, t.tipo_operacao, t.valor, t.data_hora
from clientes as c
inner join contas as ct on c.id_cliente = ct.id_cliente
inner join transacoes as t on ct.id_conta = t.id_conta
where t.valor > 10000
order by t.valor desc; 
