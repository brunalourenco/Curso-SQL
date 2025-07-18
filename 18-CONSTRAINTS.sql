-- CRIA O BANCO DE DADOS
CREATE DATABASE EXERCICIOS2

-- SELECIONA O BANCO DE DADOS
USE EXERCICIOS2

-- CRIA TABELAS

CREATE TABLE dCliente(
	id_cliente INT IDENTITY(1,1),
	nome_cliente VARCHAR(100) NOT NULL,
	genero VARCHAR(100) NOT NULL,
	data_de_nascimento DATE NOT NULL,
	cpf VARCHAR(100) NOT NULL,
	CONSTRAINT dCliente_id_cliente_pk PRIMARY KEY(id_cliente),
	CONSTRAINT dCliente_genero_ck CHECK (GENERO IN('M', 'F', 'O', 'PMD')), -- aceita apenas esses valores
	CONSTRAINT dCliente_cpf_un UNIQUE(cpf)
)

INSERT INTO dCliente(nome_cliente,genero, data_de_nascimento, cpf)
VALUES
('André Martins', 'M', '12/02/1990', '123.456.789-01'),
('Bárbara Campos', 'F', '04/01/1994', '123.456.789-02'),
('Carol Freitas', 'F', '03/06/1960', '123.456.789-03'),
('Diego Cardoso', 'M', '30/11/1993', '123.456.789-04'),
('Juliana Pires', 'F', '01/02/2002', '123.456.789-05')

SELECT * FROM dCliente

CREATE TABLE dgerente(
	id_gerente INT IDENTITY(1,1),
	nome_gerente VARCHAR(100) NOT NULL,
	data_contratacao DATE NOT NULL,
	salario FLOAT NOT NULL,
	CONSTRAINT dgerente_id_gerente_pk PRIMARY KEY(id_gerente),
	CONSTRAINT dgerente_salario_ck CHECK(salario > 0 )
)

INSERT INTO dgerente (nome_gerente, data_contratacao, salario)
VALUES
('Lucas Sampaio', '21/03/2015',6700),
('Mariana Padilha', '10/01/2003', 9900),
('Nathália Santos', '03/10/2018',7200),
('Otávio Costa', '10/04/2017', 11000 )

SELECT * FROM dgerente

CREATE TABLE fContratos(
	id_contrato INT IDENTITY(1,1),
	data_assinatura DATE DEFAULT GETDATE(),
	id_cliente INT,
	id_gerente INT,
	valor_contrato FLOAT,
	CONSTRAINT fContratos_id_contrato_pk PRIMARY KEY (id_contrato),
	CONSTRAINT fContratos_id_cliente_pk FOREIGN KEY (id_cliente) REFERENCES dcliente(id_cliente),
	CONSTRAINT fContratos_id_gerente_pk FOREIGN KEY(id_gerente) REFERENCES dgerente(id_gerente),
	CONSTRAINT fContratos_valor_contrato_ck CHECK(valor_contrato >0)
)

INSERT INTO fContratos(data_assinatura, id_cliente,id_gerente, valor_contrato)
VALUES
('12/01/2019',5 ,1,23000),
('10/02/2019',4,2,15500),
('07/03/2019',2,2,6500),
('21/03/2019',1,4,110000),
('21/03/2019',4,2,5500)

SELECT * FROM fContratos