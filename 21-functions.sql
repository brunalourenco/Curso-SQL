-- cria o banco de dados
CREATE DATABASE EXERCICIOS3

-- SELECIONA O BD CRIADO
USE EXERCICIOS3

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

-------------- FUNCTIONS ----------------------
SELECT 
	NOME_CLIENTE,
	DATA_DE_NASCIMENTO,
	DATENAME(DW, DATA_DE_NASCIMENTO)+' , '+
	DATENAME(D, DATA_DE_NASCIMENTO)+' de '+
	DATENAME(M, DATA_DE_NASCIMENTO)+ ' de'+
	DATENAME(YY, DATA_DE_NASCIMENTO) AS 'DATA COMPLETA'
FROM DCLIENTE			


-- CRIA A FUNCAO 
CREATE FUNCTION FNDATACOMPLETA(@DATA AS DATE)
RETURNS VARCHAR(MAX)
AS
BEGIN
	RETURN 	DATENAME(DW, @DATA)+' , ' +
			DATENAME(D, @DATA)+' de '+
			DATENAME(M, @DATA)+ ' de' +
			DATENAME(YY, @DATA)
END

-- CHAMA A FUNCAO

SELECT 
	NOME_CLIENTE,
	DATA_DE_NASCIMENTO,
	[dbo].[FNDATACOMPLETA](DATA_DE_NASCIMENTO) AS 'DATA COMPLETA'
FROM DCLIENTE	

-- ALTERANDO FUNCOES
CREATE FUNCTION FNDATACOMPLETA2(@DATA AS DATE)
RETURNS VARCHAR(MAX)
AS
BEGIN
	RETURN 	DATENAME(DW, @DATA)+' , ' +
			DATENAME(D, @DATA)+' de '+
			DATENAME(M, @DATA)+ ' de' +
			DATENAME(YY, @DATA)+
			CASE 
				WHEN MONTH(@DATA) < =6 THEN '(1º SEMESTRE)'
				ELSE '(2º SEMESTRE)'
			END
END

-- CHAMA A FUNCAO

SELECT 
	NOME_CLIENTE,
	DATA_DE_NASCIMENTO,
	[dbo].[FNDATACOMPLETA2](DATA_DE_NASCIMENTO) AS 'DATA COMPLETA'
FROM DCLIENTE	


------ EXEMPLO 2 --------------
SELECT * FROM DGERENTE

SELECT
	NOME_GERENTE,
	LEFT(NOME_GERENTE, CHARINDEX(' ', NOME_GERENTE)-1) AS 'PRIMEIRO NOME'
FROM DGERENTE

---- INSERI NOVO REGISTRO
INSERT INTO DGERENTE(NOME_GERENTE, DATA_CONTRATACAO, SALARIO)
VALUES
('João', '01/02/2019', 3500)

-- TRATA O PROBLEMA DE BUSCAR O NOME QUANDO NAO HA SOBRENOME
CREATE OR ALTER FUNCTION fnPrimeiroNome	(@NOMECOMPLETO AS VARCHAR(MAX))
RETURNS VARCHAR(MAX)
AS
BEGIN
	DECLARE @POSICAOESPACO AS INT
	DECLARE @RESPOSTA AS VARCHAR(MAX)

	SET @POSICAOESPACO = CHARINDEX(' ', @NOMECOMPLETO)

	IF @POSICAOESPACO = 0 
		SET @RESPOSTA = @NOMECOMPLETO
	ELSE
		SET @RESPOSTA= LEFT(@NOMECOMPLETO, @POSICAOESPACO -1)
	
	RETURN @RESPOSTA
END

-- CHAMA A FUNCAO
SELECT
	NOME_GERENTE,
	DBO.fnPrimeiroNome(nome_gerente) AS  'Primeiro Nome'
FROM DGERENTE

------------- EXERCICIOS -----------------------

/*Todas as functions dos exercícios a seguir devem ser criadas para manipulação de dados do 
banco de dados ContosoRetailDW. 

1. Crie uma Function que calcule o tempo (em anos) entre duas datas. Essa function deve 
receber dois argumentos: data_inicial e data_final. Caso a data_final não seja informada, a 
function deve automaticamente considerar a data atual do sistema. Essa function será usada 
para calcular o tempo de casa de cada funcionário. 

Obs: a função DATEDIFF não é suficiente para resolver este problema. */

USE ContosoRetailDW

SELECT TOP(10)* FROM DimEmployee

SELECT 
	STARTDATE, 
	ENDDATE,
	DATEDIFF(YEAR, STARTDATE,ENDDATE)	
FROM DimEmployee
WHERE EndDate IS NOT NULL

SELECT 
	STARTDATE, 
	ENDDATE,	
	CONVERT(DATE,GETDATE()),
	DATEDIFF(YEAR,STARTDATE,CONVERT(DATE,GETDATE()))
FROM DimEmployee
WHERE EndDate IS NULL;

-- CRIA A FUNCAO
CREATE OR ALTER FUNCTION fnCalculaDiferencaDatas (@data_inicial DATE, @data_final DATE)
RETURNS INT
AS
BEGIN
	IF @data_final IS NULL
	SET @data_final = CONVERT(DATE, GETDATE())	
	
	RETURN DATEDIFF(YEAR, @data_inicial,@data_final)
END 

-- CHAMANDO A FUNCAO
SELECT 
	FIRSTNAME,
	STARTDATE, 
	ENDDATE,
	dbo.fnCalculaDiferencaDatas (HIREDATE,ENDDATE) AS 'Tempo de casa em anos'
FROM DimEmployee


/* 2. Crie uma function que calcula a bonificação de cada funcionário (5% a mais em relação ao 
BaseRate). Porém, tome cuidado! Nem todos os funcionários deverão receber bônus... */

CREATE OR ALTER FUNCTION fnCalculaBonificacao (@BASE FLOAT, @STATUS VARCHAR(100), @PERCENTUAL FLOAT)
RETURNS FLOAT
BEGIN
	DECLARE @BONUS AS FLOAT
	IF @STATUS = 'CURRENT'
		SET @BONUS = @BASE * @PERCENTUAL
	ELSE 
		SET @BONUS = 0	
RETURN ROUND(@BONUS,2)
END

-- CHAMA A FUNCAO
SELECT 
	FIRSTNAME, 
	BASERATE,
	STATUS,
	dbo.fnCalculaBonificacao(BASERATE, STATUS, 0.05) AS BONIFICACAO
FROM DimEmployee

/* 3. Crie uma Function que retorna uma tabela. Esta function deve receber como parâmetro o 
gênero do cliente e retornar todos os clientes que são do gênero informado na function. 

Observe que esta function será utilizada particularmente com a tabela DimCustomer.
*/
USE ContosoRetailDW
SELECT TOP(500) * FROM DimCustomer

SELECT DISTINCT 
FROM DimCustomer

CREATE OR ALTER FUNCTION fnClientesPorGenero(@GENERO VARCHAR(100))
RETURNS TABLE
AS
RETURN (SELECT * FROM DIMCUSTOMER WHERE GENDER=@GENERO)

-- CHAMANDO A FUNCAO
SELECT * FROM dbo.fnClientesPorGenero('F')

/* 4. Crie uma Function que retorna uma tabela resumo com o total de produtos por cores. Sua 
function deve receber 1 argumento, onde será possível especificar de qual marca você deseja o 
resumo. */

SELECT TOP(100) * FROM DimProduct

CREATE OR ALTER FUNCTION fnProdutosPorCor (@MARCA VARCHAR(100))
RETURNS TABLE
RETURN (
		SELECT 
			COLORNAME, 
			COUNT(PRODUCTKEY) AS 'QTDE PRODUTO'
		FROM DIMPRODUCT
		WHERE BRANDNAME = @MARCA
		GROUP BY COLORNAME
		)

-- CHAMANDO A FUNCAO
SELECT *
FROM dbo.fnProdutosPorCor('Contoso')
ORDER BY DBO.fnProdutosPorCor.[QTDE PRODUTO]DESC

