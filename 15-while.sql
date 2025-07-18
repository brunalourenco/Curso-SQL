

---- Exemplo 1
DECLARE @varContador INT
SET @varContador = 1

WHILE @varContador <=10
BEGIN
	PRINT @varContador
	SET @varContador = @varContador + 1
END

----- Exemplo 2
DECLARE @varContador2 INT
SET @varContador2 = 1

WHILE @varContador2 <=10
BEGIN
	PRINT 'O valor do contador é : '+ CONVERT(VARCHAR,@varContador2)
	SET @varContador2 = @varContador2 + 1
END

-- EXERCICIOS

/* 1. Utilize o Loop While para criar um contador que comece em um valor inicial @ValorInicial e 
termine em um valor final @ValorFinal. Você deverá printar na tela a seguinte frase: 
“O valor do contador é: “ + ___  */

DECLARE @ValorInicial INT, @ValorFinal INT
SET @ValorInicial = 1
SET @ValorFinal = 8

WHILE @ValorInicial <= @ValorFinal
BEGIN

PRINT CONCAT('O valor do contador é: ',@ValorInicial)
SET @ValorInicial=@ValorInicial+1

END

/* 2. Você deverá criar uma estrutura de repetição que printe na tela a quantidade de contratações 
para cada ano, desde 1996 até 2003. A informação de data de contratação encontra-se na 
coluna HireDate da tabela DimEmployee. Utilize o formato: 
X contratações em 1996 
Y contratações em 1997 
Z contratações em 1998 
... 
... 
N contratações em 2003 
Obs: a coluna HireDate contém a data completa (dd/mm/aaaa). Lembrando que você deverá 
printar a quantidade de contratações por ano.  */

USE ContosoRetailDW

SELECT TOP(10) * FROM DimEmployee

DECLARE @AnoInicial INT, @AnoFinal INT

SET @AnoInicial =1996
SET @AnoFinal =2003

WHILE @AnoInicial <= @AnoFinal
BEGIN

DECLARE @QtdeFuncionarios INT
SET @QtdeFuncionarios = (SELECT COUNT(DISTINCT EmployeeKey) AS 'Quantidade'
						FROM DimEmployee 
						WHERE YEAR(HireDate) = @AnoInicial)

PRINT CONCAT(@QtdeFuncionarios, ' Contratações em ', @AnoInicial)
SET @AnoInicial= @AnoInicial+1

END


/* 3. Utilize um Loop While para criar uma tabela chamada Calendario, contendo uma coluna que 
comece com a data 01/01/2021 e vá até 31/12/2021. */

CREATE TABLE Calendario(
Data DATE
)

DECLARE @DataInicio DATE, @DataFim DATE
SET @DataInicio = '01/01/2021'
SET @DataFim ='31/12/2021'

WHILE @DataInicio <= @DataFim
BEGIN


INSERT INTO Calendario (Data) VALUES(@DataInicio)
SET @DataInicio=  DATEADD(DAY,1,@DataInicio)

END

SELECT * FROM Calendario

DROP TABLE Calendario











