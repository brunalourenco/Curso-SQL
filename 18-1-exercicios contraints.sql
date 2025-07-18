/* 
1. Você está responsável por criar um Banco de Dados com algumas tabelas que vão armazenar 
informações associadas ao aluguel de carros de uma locadora.  
a) O primeiro passo é criar um banco de dados chamado AlugaFacil. 
b) O seu banco de dados deve conter 3 tabelas e a descrição de cada uma delas é mostrada 
abaixo: 
Obs: você identificará as restrições das tabelas a partir de suas descrições. 
Tabela 1: Cliente - id_cliente - nome_cliente - cnh - cartao 
A tabela Cliente possui 4 colunas.  
A coluna id_cliente deve ser a chave primária da tabela, além de ser autoincrementada de forma 
automática. 
As colunas nome_cliente, cnh e cartao não podem aceitar valores nulos, ou seja, para todo 
cliente estes campos devem necessariamente ser preenchidos. 
Por fim, a coluna cnh não pode aceitar valores duplicados. 
Tabela 2: Carro - id_carro - placa - modelo - tipo 
A tabela Carro possui 3 colunas. 
A coluna id_carro deve ser a chave primária da tabela, além de ser autoincrementada de forma 
automática. 
As colunas modelo, tipo e placa não podem aceitar valores nulos. 
Os tipos de carros cadastrados devem ser: Hatch, Sedan, SUV. 
Por fim, a coluna placa não pode aceitar valores duplicados. 
Tabela 3: Locacoes - id_locacao - data_locacao - data_devolucao - id_carro - id_cliente 
A tabela Locacoes possui 5 colunas. 
A coluna id_locacao deve ser a chave primária da tabela, além de ser autoincrementada de 
forma automática. 
Nenhuma das demais colunas devem aceitar valores nulos. 
As colunas id_carro e id_cliente são chaves estrangeiras que permitirão a relação da tabela 
Locacoes com as tabelas Carro e Cliente.

*/

-- CRIA O BANCO DE DADOS
CREATE DATABASE ALUGAFACIL
USE ALUGAFACIL

-- CRIA A TABELA CLIENTE
CREATE TABLE CLIENTE (
ID_CLIENTE INT IDENTITY(1,1),
NOME_CLIENTE VARCHAR(100) NOT NULL,
CNH INT NOT NULL,
CARTAO INT NOT NULL,
CONSTRAINT ID_CLIENTE_PK PRIMARY KEY(ID_CLIENTE),
CONSTRAINT CNH_UN UNIQUE(CNH)
)

-- CRIA A TABELA CARRO
CREATE TABLE CARRO(
ID_CARRO INT IDENTITY(1,1),
MODELO VARCHAR(100) NOT NULL,
TIPO VARCHAR(100) NOT NULL,
PLACA VARCHAR(50) NOT NULL,
CONSTRAINT ID_CARRO_PK PRIMARY KEY(ID_CARRO),
CONSTRAINT TIPO_CARRO_CK CHECK(TIPO IN ('HATCH','SEDAN', 'SUV')),
CONSTRAINT PLACA_CARRO_UN UNIQUE(PLACA)
)

-- CRIA TABELA LOCACAO
CREATE TABLE LOCACAO(
ID_LOCACAO INT IDENTITY(1,1),
DATA_LOCACAO DATE,
DATA_DEVOLUCAO DATE,
ID_CARRO INT,
ID_CLIENTE INT,
CONSTRAINT ID_LOCACAO_PK PRIMARY KEY(ID_LOCACAO),
CONSTRAINT ID_CARRO_FK FOREIGN KEY(ID_CARRO) REFERENCES CARRO (ID_CARRO),
CONSTRAINT ID_CLIENTE_FK FOREIGN KEY(ID_CLIENTE) REFERENCES CLIENTE(ID_CLIENTE)
)


INSERT INTO CLIENTE (NOME_CLIENTE, CNH, CARTAO) VALUES ('João Silva', 123456, 987651);
INSERT INTO CLIENTE (NOME_CLIENTE, CNH, CARTAO) VALUES ('Maria Oliveira', 9876540, 12347);
INSERT INTO CLIENTE (NOME_CLIENTE, CNH, CARTAO) VALUES ('Carlos Pereira', 456890, 456723);
INSERT INTO CLIENTE (NOME_CLIENTE, CNH, CARTAO) VALUES ('Ana Santos', 78915600, 654287);
INSERT INTO CLIENTE (NOME_CLIENTE, CNH, CARTAO) VALUES ('Pedro Almeida', 32168700, 321987);

INSERT INTO CARRO (MODELO, TIPO, PLACA) VALUES ('Fiat Uno', 'HATCH', 'ABC-1234');
INSERT INTO CARRO (MODELO, TIPO, PLACA) VALUES ('Honda Civic', 'SEDAN', 'DEF-5678');
INSERT INTO CARRO (MODELO, TIPO, PLACA) VALUES ('Jeep Renegade', 'SUV', 'GHI-9012');
INSERT INTO CARRO (MODELO, TIPO, PLACA) VALUES ('Volkswagen Gol', 'HATCH', 'JKL-3456');
INSERT INTO CARRO (MODELO, TIPO, PLACA) VALUES ('Toyota Corolla', 'SEDAN', 'MNO-7890');

INSERT INTO LOCACAO (DATA_LOCACAO, DATA_DEVOLUCAO, ID_CARRO, ID_CLIENTE) VALUES ('2024-04-01', '2024-04-05', 1, 17);
INSERT INTO LOCACAO (DATA_LOCACAO, DATA_DEVOLUCAO, ID_CARRO, ID_CLIENTE) VALUES ('2024-04-02', '2024-04-06', 2, 20);
INSERT INTO LOCACAO (DATA_LOCACAO, DATA_DEVOLUCAO, ID_CARRO, ID_CLIENTE) VALUES ('2024-04-03', '2024-04-07', 3, 21);
INSERT INTO LOCACAO (DATA_LOCACAO, DATA_DEVOLUCAO, ID_CARRO, ID_CLIENTE) VALUES ('2024-04-04', '2024-04-08', 4, 17);
INSERT INTO LOCACAO (DATA_LOCACAO, DATA_DEVOLUCAO, ID_CARRO, ID_CLIENTE) VALUES ('2024-04-05', '2024-04-09', 5, 18);

SELECT * FROM CLIENTE
SELECT * FROM CARRO
SELECT * FROM LOCACAO

-- VIOLACAO DE CONTRAINT
INSERT INTO CARRO (MODELO, TIPO, PLACA) VALUES ('Toyota HATCH', 'HATCH', 'MNO-7890');
INSERT INTO CLIENTE (NOME_CLIENTE, CNH, CARTAO) VALUES ('Ana Silva', 123456, 45651);

-- CRIA LOCACAO DUPLICADA
INSERT INTO LOCACAO (DATA_LOCACAO, DATA_DEVOLUCAO, ID_CARRO, ID_CLIENTE) VALUES ('2024-04-01', '2024-04-05', 1, 17);
-- APAGA LOCACAO DUPLICADA
DELETE LOCACAO WHERE ID_LOCACAO =26

-- ALTERA CONSTRAINT LOCACAO PARA EVITAR LOCACAO DUPLICADA
ALTER TABLE LOCACAO
ADD CONSTRAINT LOCACAO_UNICA_UN UNIQUE(DATA_LOCACAO, DATA_DEVOLUCAO, ID_CARRO, ID_CLIENTE)