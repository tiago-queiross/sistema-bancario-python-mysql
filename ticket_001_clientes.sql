CREATE DATABASE IF NOT EXISTS banco_tq
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_general_ci;

USE banco_tq;

CREATE TABLE clientes (
    id_cliente INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(11) NOT NULL UNIQUE,
    cidade VARCHAR(50),
    segmento ENUM('Varejo', 'Alta Renda', 'Universitário') DEFAULT 'Varejo',
    renda_mensal DECIMAL(10, 2),
    score_credito INT,
    data_cadastro DATE,
    PRIMARY KEY (id_cliente)
) DEFAULT CHARSET = utf8mb4;

INSERT INTO clientes (nome, cpf, cidade, segmento, renda_mensal, score_credito, data_cadastro) VALUES
('Carlos Eduardo Silva', '12345678901', 'São Paulo', 'Varejo', 3200.00, 680, '2025-01-15'),
('Mariana Costa Almeida', '23456789012', 'São Paulo', 'Alta Renda', 14500.00, 890, '2024-06-10'),
('Lucas Ferreira Santos', '34567890123', 'Guarulhos', 'Universitário', 1400.00, 520, '2026-02-20'),
('Fernanda Oliveira Lima', '45678901234', 'São Paulo', 'Alta Renda', 22000.00, 940, '2023-11-05'),
('Roberto Mendes Souza', '56789012345', 'Santo André', 'Varejo', 2800.00, 410, '2025-08-30'),
('Juliana Rocha Pereira', '67890123456', 'São Paulo', 'Varejo', 4900.00, 750, '2024-09-12');


select * from clientes
order by renda_mensal desc;

select nome, renda_mensal, score_credito from clientes
where cidade = 'São paulo' and score_credito > 700;
o