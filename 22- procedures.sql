
USE EXERCICIOS2
--------- PROCEDURE SEM PARAMETRO --------
CREATE OR ALTER PROCEDURE prOrdenaGerentes
AS
BEGIN
	SELECT
		ID_GERENTE,
		NOME_GERENTE,
		SALARIO
	FROM DGERENTE
	ORDER BY SALARIO DESC
END

--CHAMANDO A PROCEDURE
EXECUTE prOrdenaGerentes

--------- PROCEDURE COM PARAMETRO --------
SELECT * FROM DCLIENTE

CREATE OR ALTER PROCEDURE  prListaClientes(@genero VARCHAR(MAX))
AS 
BEGIN
	SELECT
		NOME_CLIENTE,
		GENERO,
		DATA_DE_NASCIMENTO,
		CPF
	FROM DCLIENTE
	WHERE GENERO = @GENERO

END

--CHAMANDO A PROCEDURE
EXECUTE prListaClientes 'M'

------- PROCEDURE COM VARIOS PARAMETROS ----------
CREATE OR ALTER PROCEDURE  prListaClientes2(@genero VARCHAR(MAX), @ano INT)
AS 
BEGIN
	SELECT
		NOME_CLIENTE,
		GENERO,
		DATA_DE_NASCIMENTO,
		CPF
	FROM DCLIENTE
	WHERE GENERO = @GENERO AND YEAR(DATA_DE_NASCIMENTO)=@ANO

END

--CHAMANDO A PROCEDURE
EXECUTE prListaClientes2 'M', 1990


---- PROCEDURE COM VALOR DEFAULT -------
CREATE OR ALTER PROCEDURE  prListaClientes3(@genero VARCHAR(MAX)='M', @ano INT)
AS 
BEGIN
	SELECT
		NOME_CLIENTE,
		GENERO,
		DATA_DE_NASCIMENTO,
		CPF
	FROM DCLIENTE
	WHERE GENERO = @GENERO AND YEAR(DATA_DE_NASCIMENTO)=@ANO

END

--CHAMANDO A PROCEDURE
EXECUTE prListaClientes3 @ANO=1990

-------- 


------ EXERCICIOS --------
/* 

Obs. As Procedures dos exercícios 1 a 3 serão executadas nas tabelas originais do banco de 
dados ContosoRetailDW.  
1. Crie uma Procedure que resume o total de produtos por nome da categoria. Essa Procedure 
deve solicitar ao usuário qual marca deve ser considerada na análise.

*/
USE ContosoRetailDW

SELECT TOP(10)* FROM DimProduct
SELECT TOP(10)* FROM DimProductCategory
SELECT TOP(10)* FROM DimProductSubcategory

CREATE OR ALTER PROCEDURE prProdutosPorCategoriaMarca (@marca VARCHAR(MAX))
AS
BEGIN
SELECT 
	C.PRODUCTCATEGORYNAME,
	COUNT(P.PRODUCTKEY) AS 'QTDE DE PRODUTOS'
FROM DimProduct P
	 INNER JOIN DimProductSubcategory S	ON P.ProductSubCategoryKey = S.ProductSubcategoryKey
		INNER JOIN DimProductCategory C ON C.ProductCategoryKey = S.ProductCategoryKey
WHERE P.BRANDNAME = @marca
GROUP BY C.ProductCategoryName

END

EXECUTE prProdutosPorCategoriaMarca 'Contoso'

EXECUTE prProdutosPorCategoriaMarca 'Litware'

/*
2. Crie uma Procedure que lista os top N clientes de acordo com a data de primeira compra. O 
valor de N deve ser um parâmetro de entrada da sua Procedure.
*/

SELECT TOP(3) * FROM DimCustomer
SELECT TOP(3)* FROM FactOnlineSales

CREATE OR ALTER PROCEDURE topNclientes (@topn INT)
AS
BEGIN
	SELECT TOP(@topn)
		FirstName,
		EmailAddress,
		DateFirstPurchase
	FROM DimCustomer 
	WHERE CustomerType = 'Person'
	GROUP BY FirstName, EmailAddress, DateFirstPurchase
	ORDER BY  DateFirstPurchase DESC
END

EXECUTE topNclientes 10

/* 3. Crie uma Procedure que recebe 2 argumentos: MÊS (de 1 a 12) e ANO (1996 a 2003). Sua 
Procedure deve listar todos os funcionários que foram contratados no mês/ano informado.  */

SELECT TOP(5) * FROM DimEmployee

CREATE OR ALTER PROCEDURE prFuncionariosContratacao (@MES INT, @ANO INT)
AS 
BEGIN

SELECT *	
FROM DimEmployee
WHERE DATEPART(MM, HIREDATE) = @MES AND  DATEPART(YYYY, HIREDATE) = @ANO
END

EXECUTE prFuncionariosContratacao 1,2000

/*
Obs. Para os exercícios 4, 5 e 6, utilize os códigos abaixo. 
DROP DATABASE AlugaFacil 
CREATE DATABASE AlugaFacil 
USE AlugaFacil 
CREATE TABLE Carro( 
id_carro INT, 
placa VARCHAR(100) NOT NULL, 
modelo VARCHAR(100) NOT NULL, 
tipo VARCHAR(100) NOT NULL, 
valor FLOAT NOT NULL, 
CONSTRAINT carro_id_carro_pk PRIMARY KEY(id_carro) 
) 
INSERT INTO Carro(id_carro, placa, modelo, tipo, valor) VALUES 
(1, 'CRU-1111', 'Chevrolet Cruze', 'Sedan', 140000), 
(2, 'ARG-2222', 'Fiat Argo', 'Hatch', 80000), 
(3, 'COR-3333', 'Toyota Corolla', 'Sedan', 170000), 
(4, 'TIG-4444', 'Caoa Chery Tiggo', 'SUV', 190000) 
4. Crie uma Procedure que insere uma nova linha na tabela Carro. Essa nova linha deve conter 
os seguintes dados: -- id = 5 -- placa = GOL-5555 -- modelo = Volkswagen Gol -- tipo = Hatch -- valor = 80000 


*/


CREATE DATABASE AlugaFacil3
USE AlugaFacil3 

CREATE TABLE Carro( 
id_carro INT, 
placa VARCHAR(100) NOT NULL, 
modelo VARCHAR(100) NOT NULL, 
tipo VARCHAR(100) NOT NULL, 
valor FLOAT NOT NULL, 
CONSTRAINT carro_id_carro_pk PRIMARY KEY(id_carro) 
) 


INSERT INTO Carro(id_carro, placa, modelo, tipo, valor) VALUES 
(1, 'CRU-1111', 'Chevrolet Cruze', 'Sedan', 140000), 
(2, 'ARG-2222', 'Fiat Argo', 'Hatch', 80000), 
(3, 'COR-3333', 'Toyota Corolla', 'Sedan', 170000), 
(4, 'TIG-4444', 'Caoa Chery Tiggo', 'SUV', 190000)

CREATE OR ALTER PROCEDURE inserir_veiculo
AS
BEGIN
	BEGIN TRANSACTION
	INSERT INTO Carro(id_carro, placa, modelo, tipo, valor) VALUES
	(10,'GOL-5555', 'Volksvagem', 'Hatch', 80000)
	COMMIT
END

EXECUTE inserir_veiculo

SELECT * FROM CARRO

/*
5. Crie uma Procedure que altera o valor de venda de um carro. A Procedure deve receber 
como parâmetros o id_carro e o novo valor. 
*/

CREATE OR ALTER PROCEDURE atualizar_veiculo(@id INT, @novo_valor FLOAT)
AS
BEGIN
	BEGIN TRANSACTION
	UPDATE CARRO
	SET VALOR =@NOVO_VALOR
	WHERE ID_CARRO = @ID
	COMMIT
END

EXECUTE ATUALIZAR_VEICULO  1,20000

/*
6. Crie uma Precedure que exclui um carro a partir do id informado.
*/

CREATE OR ALTER PROCEDURE deleta_veiculo(@id INT)
AS
BEGIN
	BEGIN TRANSACTION
	DELETE FROM CARRO
	WHERE ID_CARRO = @ID

	COMMIT
END

EXECUTE DELETA_VEICULO 5
EXECUTE DELETA_VEICULO 6
EXECUTE DELETA_VEICULO 7
EXECUTE DELETA_VEICULO 8
EXECUTE DELETA_VEICULO 9

SELECT * FROM CARRO