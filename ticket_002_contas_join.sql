CREATE TABLE contas (
    id_conta INT NOT NULL AUTO_INCREMENT,
    numero_conta VARCHAR(10) NOT NULL UNIQUE,
    tipo_conta ENUM('Corrente', 'Poupança', 'Investimento') DEFAULT 'Corrente',
    saldo DECIMAL(10, 2) DEFAULT 0.00,
    limite_cheque_especial DECIMAL(10, 2) DEFAULT 0.00,
    id_cliente INT NOT NULL,
    PRIMARY KEY (id_conta),
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
) DEFAULT CHARSET = utf8mb4;

INSERT INTO contas (numero_conta, tipo_conta, saldo, limite_cheque_especial, id_cliente) VALUES
('1001-5', 'Corrente', 2450.50, 1000.00, 1),
('1002-3', 'Investimento', 48900.00, 5000.00, 2),
('1003-1', 'Corrente', 320.00, 200.00, 3),
('1004-0', 'Investimento', 112000.00, 10000.00, 4),
('1005-8', 'Corrente', -180.00, 500.00, 5),
('1006-6', 'Poupança', 6750.00, 0.00, 6);

select c.nome, c.segmento, ct.numero_conta, ct.tipo_conta, ct.saldo
from clientes as c
inner join contas as ct
on c.id_cliente = ct.id_cliente
order by ct.saldo desc;

select c.nome, ct.numero_conta, ct.saldo, ct.limite_cheque_especial
from clientes as c
inner join contas as ct
on c.id_cliente = ct.id_cliente
where ct.saldo < 0; 
