/* 
1. Crie uma tabela chamada Carro com os dados abaixo. 
Obs: não se preocupe com constraints, pode criar uma tabela simples. 

2. Execute as seguintes transações no banco de dados, sempre na tabela Carro. Lembre-se de 
dar um COMMIT para efetivar cada uma das transações. 
a) Inserir uma nova linha com os seguintes valores: 
id_carro = 6 
placa = CDR-0090 
modelo = Fiat Argo 
t ipo = Hatch 
b) Atualizar o tipo do carro de id = 1 de Hatch para Sedan. 
c) Deletar a linha referente ao carro de id = 6.

*/

-- CRIA DATABASE
CREATE DATABASE BD_CARROS
USE BD_CARROS

-- CRIA DATABASE
CREATE TABLE CARRO(
ID_CARRO INT IDENTITY(1,1),
PLACA VARCHAR(100) NOT NULL,
MODELO VARCHAR(100) NOT NULL,
TIPO VARCHAR(100) NOT NULL
CONSTRAINT ID_CARRO_PK PRIMARY KEY(ID_CARRO),
CONSTRAINT CARRO_PLACA_UN UNIQUE(PLACA)
)

INSERT INTO CARRO (PLACA, MODELO, TIPO)
VALUES
('ABC-1234', 'Hyundai', 'Hatch'),
('ABC-1235', 'Fiat Cronos', 'Sedan'),
('ABC-2365', 'Citroen', 'SUV'),
('ABC-5695','Nissan','SUV'),
('DCB', 'Chevrolet', 'Sedan')

-- INSERIR LINHA COM TRANSACTION
BEGIN TRANSACTION INSERT_VEICULO
	INSERT INTO CARRO(PLACA, MODELO, TIPO) VALUES
	('BDC-5983','Fiat','Sedan')
COMMIT TRANSACTION INSERT_VEICULO

-- SELECIONA DADOS DE CARRO
SELECT * FROM CARRO

-- UPDATE LINHA COM TRANSACTION
BEGIN TRANSACTION 
	UPDATE CARRO
	SET PLACA= 'DCB-2465'
	WHERE ID_CARRO=6
COMMIT 

--DELETA LINHA COM TRANSACTION
BEGIN TRANSACTION 
	DELETE FROM CARRO
	WHERE ID_CARRO = 1
COMMIT 

-- SELECIONA DADOS DE CARRO
SELECT * FROM CARRO