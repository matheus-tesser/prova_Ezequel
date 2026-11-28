--v3--

CREATE TABLE cliente (
    id_cliente SERIAL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cpf VARCHAR(11) UNIQUE NOT NULL,
    email VARCHAR(50) NOT NULL,
    telefone VARCHAR(50),
    data_nascimento DATE,
    senha_hash VARCHAR(255),
    cep CHAR(8),
    logradouro VARCHAR(120),
    numero VARCHAR(10),
    cidade VARCHAR(80),
    uf CHAR(2),
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE agencia (
    id_agencia SERIAL PRIMARY KEY,
    numero CHAR(4),
    nome VARCHAR(60),
    cidade VARCHAR(80),
    uf CHAR(2)
);

CREATE TABLE tipo_operacao (
    id_tipo SERIAL PRIMARY KEY,
    codigo VARCHAR(12),
    descricao VARCHAR(40),
    sinal INT
);

CREATE TABLE contas (
    id_conta SERIAL PRIMARY KEY,
    numero CHAR(9) NOT NULL,
    id_cliente INT REFERENCES cliente(id_cliente) NOT NULL,
    id_agencia INT REFERENCES agencia(id_agencia) NOT NULL,
    senha_transacao VARCHAR(255),
    status VARCHAR(10),
    saldo NUMERIC(12,2) DEFAULT 0,
    aberta_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE sessao (
    id SERIAL PRIMARY KEY,
    token CHAR(64) NOT NULL,
    id_conta INT REFERENCES contas(id_conta) NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expira_em TIMESTAMP NOT NULL,
    ip VARCHAR(45)
);

CREATE TABLE favoritos (
    id_favoritos SERIAL PRIMARY KEY,
    id_cliente INT REFERENCES cliente(id_cliente) NOT NULL,
    id_conta INT REFERENCES contas(id_conta) NOT NULL,
    apelido VARCHAR(50),
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE transferencia (
    id_transacao SERIAL PRIMARY KEY,
    id_conta_origem INT REFERENCES contas(id_conta) NOT NULL,
    id_conta_destino INT REFERENCES contas(id_conta) NOT NULL,
    valor NUMERIC(12,2) NOT NULL,
    realizada_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    descricao VARCHAR(80)
);

CREATE TABLE operacao (
    id_operacao SERIAL PRIMARY KEY,
    id_conta INT REFERENCES contas(id_conta) NOT NULL,
    id_cliente INT REFERENCES cliente(id_cliente) NOT NULL,
    id_transacao INT REFERENCES transferencia(id_transacao),
    id_tipo INT REFERENCES tipo_operacao(id_tipo) NOT NULL,
    valor NUMERIC(12,2),
    saldo_apos NUMERIC(12,2),
    realizada_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);



INSERT INTO cliente (
    nome, cpf, email, telefone, data_nascimento,
    senha_hash, cep, logradouro, numero, cidade, uf
)
VALUES (
    'Joao da Silva',
    '12345678900',
    'joao@gmail.com',
    '15999998888',
    '1995-05-20',
    'hash_senha_123',
    '18200000',
    'Rua das Flores',
    '123',
    'Itapetininga',
    'SP'
);

INSERT INTO agencia (numero, nome, cidade, uf)
VALUES ('0001', 'Agencia Central', 'Itapetininga', 'SP');

INSERT INTO tipo_operacao (codigo, descricao, sinal)
VALUES
('DEPOSITO', 'Deposito', 1),
('SAQUE', 'Saque', -1),
('TRANSFERENCIA', 'Transferencia', -1);

INSERT INTO contas (
    numero, id_cliente, id_agencia,
    senha_transacao, status, saldo
)
VALUES
(
    '123456789',
    1,
    1,
    'hash_transacao_123',
    'ATIVA',
    1500.00
),
(
    '987654321',
    1,
    1,
    'hash_transacao_456',
    'ATIVA',
    500.00
);

INSERT INTO sessao (
    token, id_conta, expira_em, ip
)
VALUES (
    'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',
    1,
    '2026-12-27 12:00:00',
    '127.0.0.1'
);

INSERT INTO favoritos (
    id_cliente, id_conta, apelido
)
VALUES (
    1,
    2,
    'Conta secundaria'
);

INSERT INTO transferencia (
    id_conta_origem,
    id_conta_destino,
    valor,
    descricao
)
VALUES (
    1,
    2,
    200.00,
    'Teste de transferencia'
);

INSERT INTO operacao (
    id_conta,
    id_cliente,
    id_transacao,
    id_tipo,
    valor,
    saldo_apos
)
VALUES (
    1,
    1,
    1,
    3,
    200.00,
    1300.00
);

INSERT INTO operacao (
    id_conta,
    id_cliente,
    id_transacao,
    id_tipo,
    valor,
    saldo_apos
)
VALUES (
    2,
    1,
    1,
    1,
    200.00,
    700.00
);
