-- Geração de Modelo físico
-- Sql ANSI 2003 - brModelo.



CREATE TABLE armazem (
endereco VARCHAR(255),
codigo VARCHAR(100) PRIMARY KEY
);

CREATE TABLE cliente (
nome VARCHAR(100),
faturamento_acumulado DECIMAL(10,2),
limite_credito DECIMAL(10,2),
endereco VARCHAR(255),
codigo_vendedor VARCHAR( 100),
codigo VARCHAR( 255) PRIMARY KEY
)

CREATE TABLE vendedor (
enderco VARCHAR(255),
comissao DECIMAL(10,2),
nome VARCHAR(150),
codigo VARCHAR(100) PRIMARY KEY
);

CREATE TABLE peca (
descricao VARCHAR(255),
preco DECIMAL(10,2),
quantidade_estoque NUMERIC(100),
codigo VARCHAR(100) PRIMARY KEY,
codigo_armazem VARCHAR(10)
)

CREATE TABLE item_pedido (
quantidade NUMERIC(10),
preco DECIMAL(10,2),
codigo_peca VARCHAR(100),
numero_pedido NUMERIC(100 )
);

CREATE TABLE pedido (
nome VARCHAR(100),
endereco VARCHAR(255),
numero NUMERIC(100),
data DATETIME,
codigo_vendedor VARCHAR(10),
endereco_cliente VARCHAR(10),
FOREIGN KEY(codigo_vendedor) REFERENCES vendedor (codigo),
FOREIGN KEY(codigo_cliente) REFERENCES cliente (codigo)
);

ALTER TABLE item_pedido ADD FOREIGN KEY(codigo_peca) REFERENCES peca(codigo)