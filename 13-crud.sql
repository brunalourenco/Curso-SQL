-- CRIA O BANCO DE DADOS
CREATE DATABASE SQLImpressionador

-- SELECIONA BD
USE SQLImpressionador

-- CRIA TABELA CLIENTES
CREATE TABLE clientes(
id_cliente INT,
nome VARCHAR(60),
telefone INT,
email VARCHAR (50)
)

-- CRIA TABELA PRODUTOS
CREATE TABLE Produtos(
id_produto INT,
nome VARCHAR(50),
data_validade DATE,
preco DECIMAL(6,2)
)

-- INSERIR DADOS NO BANCO
INSERT INTO Produtos(id_produto, nome, data_validade, preco)
VALUES
(1,'Arroz', '2025-12-20', 32.9),
(2, 'Feijão', '2025-10-25', 9.8),
(3,'Óleo', '2025-09-10', 7.8)

-- ATUALIZA TABELA PRODUTOS
UPDATE Produtos
SET nome='Macarrão'
WHERE id_produto = 3

-- ALTERA A ESTRUTURA DA TABELA DE PRODUTOS
ALTER TABLE Produtos
ALTER COLUMN nome VARCHAR(1000)

-- DELETA PRODUTO
DELETE
FROM Produtos
WHERE id_produto = 2

--SELECIONA DADOS 
SELECT * FROM Produtos

-- DELETA TABELA
DROP TABLE Clientes

-- INSERIR DADOS DE OUTRA TABELA NA TABELA PRODUTOS
INSERT INTO Produtos(id_produto, nome, data_validade, preco)
SELECT
	ProductKey,
	ProductName,
	AvailableForSaleDate,
	UnitPrice
FROM ContosoRetailDW.dbo.DimProduct

SELECT * FROM Produtos

CREATE TABLE Funcionarios(
id_funcionario INT,
nome VARCHAR(30),
salario FLOAT,
data_nascimento DATETIME)

INSERT INTO Funcionarios (id_funcionario, nome, salario, data_nascimento)
VALUES
(1, 'João Silva', 3500.00, '12/04/1985'),
(2, 'Maria Oliveira', 4200.50, '23/09/1990'),
(3, 'Carlos Pereira', 2800.75, '15/01/1982'),
(4, 'Ana Costa', 5000.00, '30/07/1978'),
(5, 'Pedro Santos', 3100.25, '05/11/1995')

-- Adicionar coluna de cargo
ALTER TABLE Funcionarios
ADD cargo VARCHAR(100), bonus FLOAT

-- Atualiza tabela 
UPDATE Funcionarios SET cargo= 'Analista I', bonus= 0.17 WHERE id_funcionario= 1
UPDATE Funcionarios SET cargo= 'Coordenador', bonus= 0.15 WHERE id_funcionario= 2
UPDATE Funcionarios SET cargo= 'Assistente', bonus= 0.10 WHERE id_funcionario= 3
UPDATE Funcionarios SET cargo= 'Gerente', bonus= 0.20 WHERE id_funcionario= 4
UPDATE Funcionarios SET cargo= 'Analista', bonus= 0.15 WHERE id_funcionario= 5

SELECT * FROM Funcionarios

-- Altera o tipo de dados
ALTER TABLE Funcionarios
ALTER COLUMN salario INT

-- Deleta colunas
ALTER TABLE Funcionarios
DROP COLUMN cargo, bonus

SELECT * FROM Funcionarios

-- EXERCICIOS
--1)
-- CRIA BANCO DE DADOS
CREATE DATABASE BD_Teste

-- EXCLUI BANCO DE DADOS
DROP DATABASE BD_Teste

-- CRIA BANCO DE DADOS
CREATE DATABASE Exercicios

--2)
USE Exercicios

-- CRIA AS TABELAS
CREATE TABLE dCliente(
ID_Cliente INT NOT NULL PRIMARY KEY,
Nome_Cliente VARCHAR(100),
Data_Nascimento DATE
)

CREATE TABLE dGerente(
ID_Gerente INT NOT NULL PRIMARY KEY,
Nome_Gerente VARCHAR(100), 
Data_Contratacao DATE,
Salario DECIMAL(10,2)
)

--Renomeia a tabela do Gerente
EXEC sp_rename 'Gerente', 'dGerente', 'OBJECT';

CREATE TABLE fContratos(
ID_Contrato INT NOT NULL PRIMARY KEY,
Data_Assinatura DATE,
Valor_Contrato DECIMAL(10,2),
ID_Cliente INT FOREIGN KEY REFERENCES dCliente(ID_Cliente),
ID_Gerente INT FOREIGN KEY REFERENCES dGerente(ID_Gerente)
)

-- selecionando tabelas
SELECT * FROM dCliente
SELECT * FROM dGerente
SELECT * FROM fContratos

--Alterando tipo de dados 
ALTER TABLE dCliente
ALTER COLUMN Data_Nascimento DATETIME

ALTER TABLE dGerente
ALTER COLUMN Data_Contratacao DATETIME

ALTER TABLE dGerente
ALTER COLUMN Salario FLOAT

ALTER TABLE fContratos
ALTER COLUMN Data_Assinatura DATETIME

ALTER TABLE fContratos
ALTER COLUMN Valor_Contrato FLOAT

-- selecionando tabelas
SELECT * FROM dCliente
SELECT * FROM dGerente
SELECT * FROM fContratos

-- inserindo registros

INSERT INTO dCliente (ID_Cliente, Nome_Cliente, Data_Nascimento)
VALUES
(1, 'Lucas Almeida', '15/01/2023'),
(2, 'Mariana Souza', '20/02/2023'),
(3, 'Felipe Costa', '05/03/2023'),
(4, 'Aline Pereira', '10/04/2023'),
(5, 'Rafael Lima', '25/05/2023'),
(6, 'Sofia Martins', '30/06/2023'),
(7, 'Bruno Silva', '12/07/2023'),
(8, 'Larissa Rocha', '18/08/2023'),
(9, 'Gustavo Nunes', '22/09/2023'),
(10, 'Camila Fernandes', '01/10/2023')

INSERT INTO dGerente (Id_Gerente, Nome_Gerente, Data_Contratacao, Salario)
VALUES
(1, 'Carlos Silva', '15/01/2023', 5000),
(2, 'Ana Pereira', '20/02/2023', 5500),
(3, 'João Santos', '05/03/2023', 6000),
(4, 'Maria Oliveira', '10/04/2023', 5200),
(5, 'Pedro Almeida', '25/05/2023', 5800),
(6, 'Luana Costa', '30/06/2023', 6100),
(7, 'Ricardo Lima', '12/07/2023', 5300),
(8, 'Fernanda Nunes', '18/08/2023', 5700),
(9, 'Bruno Martins', '22/09/2023', 5900),
(10, 'Sofia Rocha', '01/10/2023', 6200)

INSERT INTO fContratos (ID_Contrato, Data_Assinatura, Valor_Contrato, ID_Cliente, ID_Gerente)
VALUES
(1, '10/01/2023', 15000, 1, 1),
(2, '15/02/2023', 20000, 2, 2),
(3, '20/03/2023', 18000, 3, 3),
(4, '25/04/2023', 22000, 4, 4),
(5, '30/05/2023', 25000, 5, 5),
(6, '05/06/2023', 30000, 6, 6),
(7, '10/07/2023', 27000, 7, 7),
(8, '15/08/2023', 32000, 8, 8),
(9, '20/09/2023', 35000, 9, 9),
(10, '25/09/2023', 40000, 10, 10)


-- ADICIONA UMA LINHA EM CADA TABELA
INSERT INTO dCliente (ID_Cliente, Nome_Cliente, Data_Nascimento)
VALUES
(11, 'Bruna Duarte', '13/02/1991')

INSERT INTO dGerente (Id_Gerente, Nome_Gerente, Data_Contratacao, Salario)
VALUES
(11, 'Carlos Emildo', '15/10/1978', 9000)

INSERT INTO fContratos (ID_Contrato, Data_Assinatura, Valor_Contrato, ID_Cliente, ID_Gerente)
VALUES
(11, '12/12/2024', 19000, 2, 8)

-- selecionando tabelas
SELECT * FROM dCliente
SELECT * FROM dGerente
SELECT * FROM fContratos

-- ALTERA DADOS
UPDATE fContratos
SET Data_Assinatura = '17/03/2019',
	ID_Gerente = 2,
	Valor_Contrato = 33500
WHERE ID_Contrato = 4

-- EXCLUI LINHA DE TABELAS
SELECT * FROM fContratos

DELETE fContratos
WHERE ID_Contrato = 4