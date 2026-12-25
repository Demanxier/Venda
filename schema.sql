CREATE TABLE IF NOT EXISTS produtos (
    codigo VARCHAR(50) PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    quantidade INT NOT NULL DEFAULT 0,
    preco NUMERIC(10, 2) NOT NULL
);

CREATE TABLE IF NOT EXISTS clientes (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL UNIQUE,
    endereco VARCHAR(255),
    is_vip BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE IF NOT EXISTS vendas (
    id SERIAL PRIMARY KEY,
    cliente_nome VARCHAR(150) NOT NULL,
    forma_pagamento VARCHAR(50) NOT NULL,
    total NUMERIC(10, 2) NOT NULL,
    data TIMESTAMP NOT NULL
);

CREATE TABLE IF NOT EXISTS itens_venda (
    id SERIAL PRIMARY KEY,
    venda_id INT NOT NULL REFERENCES vendas(id) ON DELETE CASCADE,
    produto_codigo VARCHAR(50) NOT NULL REFERENCES produtos(codigo),
    quantidade INT NOT NULL,
    preco_unitario NUMERIC(10, 2) NOT NULL
);

INSERT INTO produtos (codigo, nome, quantidade, preco) VALUES
    ('P001', 'Teclado Mecânico', 15, 299.90),
    ('P002', 'Mouse Sem Fio', 30, 129.90),
    ('P003', 'Monitor 24 Full HD', 8, 899.00)
ON CONFLICT (codigo) DO NOTHING;
