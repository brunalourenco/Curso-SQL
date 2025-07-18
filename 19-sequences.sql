--CRIA A SEQUENCE
CREATE SEQUENCE CLIENTE_SEQ
AS INT
START WITH 1
MAXVALUE 99999
INCREMENT BY 1
NO CYCLE

-- MOSTRA O PROXIMO VALOR DA SEQUENCE
SELECT NEXT VALUE FOR CLIENTE_SEQ

-- EXCLUIR SEQUENCE
DROP SEQUENCE CLIENTE_SEQ

--APLICANDO EM TABELAS
-- CRIA A SEQUENCE
CREATE SEQUENCE PROJETO_SEQ
AS INT
START WITH 1
INCREMENT BY 1
NO MAXVALUE
NO CYCLE

--DROP SEQUENCE PROJETOS_SEQ

-- CRIA A TABELA
CREATE TABLE DPROJETO(
ID_PROJETO INT,
NOME_PROJETO VARCHAR(100) NOT NULL,
CONSTRAINT AREA_ID_AREA_PK PRIMARY KEY(ID_PROJETO)
)

--INSERINDO DADOS 
INSERT INTO DPROJETO(ID_PROJETO,NOME_PROJETO)VALUES
	(NEXT VALUE FOR PROJETO_SEQ, 'PLANEJAMENTO ESTRATEGICO'),
	(NEXT VALUE FOR PROJETO_SEQ, 'DESENVOLVIMENTO APP')

-- SELECIONA OS DADOS
SELECT * FROM DPROJETO

/* EXERCICIOS

0. Crie o Banco de Dados AlugaFacil, onde serão criadas as sequences e tabelas dos exercícios. 
1. Vamos criar Sequences que serão utilizadas nas tabelas: Carro, Cliente e Locacoes. 
Essas sequences serão chamadas de: cliente_seq, carro_seq e locaçoes_seq. 
Todas essas sequences devem começar pelo número 1, incrementar de 1 em 1 e não terem 
valor máximo. 
2. Utilize as sequences nas 3 tabelas: Carro, Cliente e Locacoes. Você deve excluir as tabelas 
existentes e recriá-las. Lembre-se que não é necessário utilizar a constraint IDENTITY nas 
colunas de chave primária uma vez que nelas serão usadas as Sequences.  
Tabela 1: Cliente - id_cliente - nome_cliente - cnh - cartao 
A tabela Cliente possui 4 colunas.  
A coluna id_cliente deve ser a chave primária da tabela. 
As colunas nome_cliente, cnh e cartao não podem aceitar valores nulos, ou seja, para todo 
cliente estes campos devem necessariamente ser preenchidos. 
Por fim, a coluna cnh não pode aceitar valores duplicados. 
Tabela 2: Carro - id_carro - placa - modelo - tipo 
A tabela Carro possui 3 colunas. 
A coluna id_carro deve ser a chave primária da tabela. 
As colunas modelo, tipo e placa não podem aceitar valores nulos. 
Os tipos de carros cadastrados devem ser: Hatch, Sedan, SUV. 
Por fim, a coluna placa não pode aceitar valores duplicados. 
Tabela 3: Locacoes - id_locacao - data_locacao - data_devolucao - id_carro - id_cliente 
A tabela Locacoes possui 5 colunas. 
A coluna id_locacao deve ser a chave primária da tabela. 
Nenhuma das demais colunas devem aceitar valores nulos. 
As colunas id_carro e id_cliente são chaves estrangeiras que permitirão a relação da tabela 
Locacoes com as tabelas Carro e Cliente. 
3. Exclua as sequences criadas.

*/

-- CRIA SEQUENCES
CREATE SEQUENCE CARRO_SEQ
AS INT
START WITH 1
INCREMENT BY 1
NO MAXVALUE
NO CYCLE

CREATE SEQUENCE CLIENTE_SEQ
AS INT
START WITH 1
INCREMENT BY 1
NO MAXVALUE
NO CYCLE

CREATE SEQUENCE LOCACAO_SEQ
AS INT
START WITH 1
INCREMENT BY 1
NO MAXVALUE
NO CYCLE

-- CRIA O BANCO DE DADOS
CREATE DATABASE ALUGAFACIL2
USE ALUGAFACIL2

-- CRIA AS TABELAS
CREATE TABLE CLIENTE(
ID_CLIENTE INT,
NOME_CLIENTE VARCHAR(100) NOT NULL,
CNH INT NOT NULL,
CARTAO INT NOT NULL,
CONSTRAINT CLIENTE_ID_CLIENTE_PK PRIMARY KEY(ID_CLIENTE),
CONSTRAINT CLIENTE_CNH_UN UNIQUE(CNH)
)

CREATE TABLE CARRO(
ID_CARRO INT,
PLACA VARCHAR(100) NOT NULL,
MODELO VARCHAR(100) NOT NULL,
TIPO VARCHAR(100) NOT NULL,
CONSTRAINT CARRO_ID_CARRO_PK PRIMARY KEY(ID_CARRO),
CONSTRAINT CARRO_TIPO_CK CHECK(TIPO IN('HATCH','SEDAN','SUV')),
CONSTRAINT CARRO_PLACA_UN UNIQUE(PLACA)
)

CREATE TABLE LOCACAO(
ID_LOCACAO INT,
DATA_LOCACAO DATE,
DATA_DEVOLUCAO DATE, 
ID_CARRO INT,
ID_CLIENTE INT,
CONSTRAINT LOCACAO_ID_LOCACAO_PK PRIMARY KEY(ID_LOCACAO),
CONSTRAINT LOCACAO_DADOS_UN UNIQUE(DATA_LOCACAO, DATA_DEVOLUCAO, ID_CARRO, ID_CLIENTE),
CONSTRAINT CARRO_ID_CARRO_FK FOREIGN KEY (ID_CARRO) REFERENCES CARRO(ID_CARRO),
CONSTRAINT CLIENTE_ID_CLIENTE_FK FOREIGN KEY(ID_CLIENTE) REFERENCES CLIENTE(ID_CLIENTE)
)

-- INSERINDO DADOS

INSERT INTO CLIENTE (ID_CLIENTE, NOME_CLIENTE, CNH, CARTAO) VALUES
	(NEXT VALUE FOR CLIENTE_SEQ, 'João Silva', 123457, 987651),
	(NEXT VALUE FOR CLIENTE_SEQ, 'Maria Oliveira', 9876540, 12347),
	(NEXT VALUE FOR CLIENTE_SEQ, 'Carlos Pereira', 456890, 456723)

INSERT INTO CARRO (ID_CARRO, MODELO, TIPO, PLACA) VALUES
	(NEXT VALUE FOR CARRO_SEQ, 'Fiat Uno', 'HATCH', 'ABC-1234'),
	 (NEXT VALUE FOR CARRO_SEQ,'Honda Civic', 'SEDAN', 'DEF-5678'),
	(NEXT VALUE FOR CARRO_SEQ, 'Jeep Renegade', 'SUV', 'GHI-9012')

INSERT INTO LOCACAO (ID_LOCACAO, DATA_LOCACAO, DATA_DEVOLUCAO, ID_CARRO, ID_CLIENTE) VALUES
	(NEXT VALUE FOR LOCACAO_SEQ, '2024-04-01', '2024-04-05', 1, 1),
	(NEXT VALUE FOR LOCACAO_SEQ, '2024-04-02', '2024-04-06', 2, 2),
	(NEXT VALUE FOR LOCACAO_SEQ, '2024-04-03', '2024-04-07', 3, 2)


-- APAGA A SEQUENCE
DROP SEQUENCE CLIENTE_SEQ
DROP SEQUENCE CARRO_SEQ
DROP SEQUENCE LOCACAO_SEQ


SELECT * FROM CLIENTE
SELECT * FROM CARRO
SELECT * FROM LOCACAO