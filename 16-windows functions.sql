------------- Código para Criação da Tabela Lojas --------------

CREATE DATABASE WF
USE WF

CREATE TABLE Lojas(
   ID_Loja INT,
   Nome_Loja VARCHAR(100),
   Regiao VARCHAR(100),
   Qtd_Vendida FLOAT
)

INSERT INTO LOJAS(ID_Loja, Nome_Loja, Regiao, Qtd_Vendida)
VALUES
   (1, 'Botafogo Praia&Mar', 'Sudeste', 1800),
   (2, 'Lojas Vitoria', 'Sudeste', 800),
   (3, 'Empórioi Mineirinho', 'Sudeste', 2300),
   (4, 'Central Paulista', 'Sudeste', 1800),
   (5, 'Rio 90 graus', 'Sudeste', 700),
   (6, 'Casa Flor & Anópolis', 'Sul', 2100),
   (7, 'Pampas & Co', 'Sul', 990),
   (8, 'Paraná Papéis', 'Sul', 2800),
   (9, 'Amazonas Prime', 'Norte', 4200),
   (10, 'Pará Bens', 'Norte', 3200),
   (11, 'Tintas Rio Branco', 'Norte', 1500),
   (12, 'Nordestemido Hall', 'Nordeste', 1910),
  (13, 'Cachoerinha Loft', 'Nordeste', 2380)

-- Crie uma coluna contendo a soma total das vendas da tabela Lojas
SELECT
	ID_Loja,
	Nome_Loja,
	Regiao,
	Qtd_Vendida,
	SUM(Qtd_vendida) OVER() AS 'Total_vendido'
FROM Lojas

-- Crie uma coluna com a soma do total de vendas por Loja
SELECT
	ID_Loja,
	Nome_Loja,
	Regiao,
	Qtd_Vendida,
	SUM(Qtd_vendida) OVER(PARTITION BY Regiao) AS 'Total_vendido por Regiao'
FROM Lojas
ORDER BY ID_Loja

-- Crie uma coluna com o % de vendas por loja
SELECT
	ID_Loja,
	Nome_Loja,
	Regiao,
	Qtd_Vendida,	
	SUM(Qtd_vendida) OVER(PARTITION BY Regiao) AS 'Total_vendido por Regiao'/
	SUM(Qtd_vendida) OVER() AS 'Total_vendido'
FROM Lojas

-- Crie uma coluna com a contagem de Lojas por Regiao
SELECT
	ID_Loja,
	Nome_Loja,
	Regiao,
	Qtd_Vendida,
	COUNT(ID_Loja) OVER(PARTITION BY Regiao) AS 'Qtde lojas por Regiao'
FROM Lojas
ORDER BY ID_Loja

-- Crie uma coluna com o % de vendas por loja
SELECT
	ID_Loja,
	Nome_Loja,
	Regiao,
	Qtd_Vendida,	
	SUM(Qtd_vendida) OVER() AS 'Total_vendido',
	FORMAT(Qtd_vendida/ SUM (Qtd_vendida) OVER(),'0.00%') AS '% do Total'
FROM Lojas
ORDER BY ID_Loja


-- Crie uma coluna com o % de vendas por Regiao
SELECT
	ID_Loja,
	Nome_Loja,
	Regiao,
	Qtd_Vendida,	
	SUM(Qtd_vendida) OVER(PARTITION BY Regiao) AS 'Total_vendido por Regiao',
	FORMAT(Qtd_vendida/ SUM (Qtd_vendida) OVER(PARTITION BY Regiao),'0.00%') AS '% do Total'
FROM Lojas
ORDER BY ID_Loja

-- funcoes de classificacao

SELECT
	ID_Loja,
	Nome_Loja,
	Regiao,
	Qtd_Vendida,
	ROW_NUMBER() OVER (ORDER BY Qtd_Vendida  DESC) AS  'row number',
	RANK() OVER (ORDER BY Qtd_Vendida DESC) AS 'rank',
	DENSE_RANK() OVER(ORDER BY Qtd_Vendida DESC) AS 'dense',
	NTILE(3) OVER (ORDER BY Qtd_Vendida DESC) AS 'ntile'
FROM Lojas

-- exemplo de uso do row number
-- Qual a participação por Regiao ?

SELECT
	ID_Loja,
	Nome_Loja,
	Regiao,
	ROW_NUMBER() OVER(PARTITION BY Regiao ORDER BY Qtd_Vendida DESC) AS 'row number Regiao'
FROM Lojas
ORDER BY Regiao

-- crie uma tabela com o total de vendas por regiao e adicione coluna de ranking
SELECT
	Regiao,
	SUM(Qtd_Vendida) AS	'Total vendido',
	RANK () OVER(ORDER BY SUM(Qtd_vendida) DESC) AS 'Ranking'
FROM 
	Lojas
GROUP BY Regiao
ORDER BY [Total vendido] DESC


CREATE TABLE Resultado(
Data_Fechamento DATETIME,
Faturamento_MM FLOAT)


INSERT INTO Resultado(Data_Fechamento, Faturamento_MM)
VALUES
	('01/01/2020', 8),
	('01/02/2020', 10),
	('01/03/2020', 6),
	('01/04/2020', 9),
	('01/05/2020', 5),
	('01/06/2020', 4),
	('01/07/2020', 7),
	('01/08/2020', 11),
	('01/09/2020', 9),
	('01/10/2020', 12),
	('01/11/2020', 11),
	('01/12/2020', 10)

SELECT * FROM Resultado

-- SOMA MOVEL
SELECT 
	Data_Fechamento,
	Faturamento_MM,
	SUM(Faturamento_MM) OVER (ORDER BY Data_Fechamento ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) AS 'soma movel'
FROM 
	Resultado

-- SOMA ACUMULADA
SELECT 
	Data_Fechamento,
	Faturamento_MM,
	SUM(Faturamento_MM) OVER (ORDER BY Data_Fechamento ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS 'acumulado'
FROM 
	Resultado
-- LAG E LED (buscando valor da linha anterior e posterior) - funcoes de deslocamento

SELECT
	Data_Fechamento,
	Faturamento_MM,
	LAG(Faturamento_MM, 1,0) OVER (ORDER BY Data_Fechamento) AS 'Lag',
	LEAD(Faturamento_MM,1,0) OVER (ORDER BY Data_Fechamento) AS 'Lead'
FROM Resultado

-- CALCULO DE CRESCIMENTO MoM
-- Crescimento MoM = (Mês atual / Mês anterior)-1
SELECT
	Data_Fechamento,
	Faturamento_MM,
	FORMAT(
	(Faturamento_MM/LAG(Faturamento_MM, 1)OVER(ORDER BY Data_Fechamento) -1),
	'0.00%')AS '% Crescimento MoM'
FROM Resultado

-- LAG E LED (buscando valor da linha anterior e posterior) - funcoes de deslocamento

SELECT
	Data_Fechamento,
	Faturamento_MM,
	LAG(Faturamento_MM, 1,0) OVER (ORDER BY Data_Fechamento) AS 'Lag',
	LEAD(Faturamento_MM,1,0) OVER (ORDER BY Data_Fechamento) AS 'Lead'
FROM Resultado

-- CALCULO DE CRESCIMENTO MoM
-- Crescimento MoM = (Mês atual / Mês anterior)-1
SELECT
	Data_Fechamento,
	Faturamento_MM,
	FORMAT(	(Faturamento_MM/LAG(Faturamento_MM, 1) OVER(ORDER BY Data_Fechamento) -1),'0.00%')AS '% Crescimento MoM'
FROM Resultado

-- NULLIF
SELECT NULLIF(4,4)
SELECT NULLIF(4,0)

-- CALCULO DE CRESCIMENTO MoM
-- Crescimento MoM = (Mês atual / Mês anterior)-1
SELECT
	Data_Fechamento,
	Faturamento_MM,
	FORMAT(	(Faturamento_MM/NULLIF(LAG(Faturamento_MM, 1,0) OVER(ORDER BY Data_Fechamento),0)) -1,'0.00%')AS '% Crescimento MoM'
FROM Resultado

-- FIRST E LAST VALUE
SELECT
	Data_Fechamento,
	Faturamento_MM,
	FIRST_VALUE(Faturamento_MM)OVER(ORDER BY Data_Fechamento) AS '1º valor',
	LAST_VALUE(Faturamento_MM) OVER (ORDER BY Data_Fechamento) AS 'último valor'
FROM Resultado
--LAST olha o valor linha a linha
-- FIRST olha um unico valor no conjunto de dados

-- CORRIGINDO VALOR DO LAST
SELECT
	Data_Fechamento,
	Faturamento_MM,
	FIRST_VALUE(Faturamento_MM)OVER(ORDER BY Data_Fechamento) AS '1º valor',
	LAST_VALUE(Faturamento_MM) OVER (ORDER BY Data_Fechamento
		ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS 'último valor'
FROM Resultado

---------------------------- EXERCICIOS ---------------------------------------------
/*Para resolver os exercícios 1 a 4, crie uma View chamada vwProdutos, que contenha o 
agrupamento das colunas BrandName, ColorName e os totais de quantidade vendida por 
marca/cor e também o total de receita por marca/cor. 

1. Utilize a View vwProdutos para criar uma coluna extra calculando a quantidade total vendida 
dos produtos. */
USE ContosoRetailDW
GO
CREATE VIEW vwProdutos2 AS 
SELECT 
	BrandName AS 'Marca', 
	ColorName AS 'Cor', 
	COUNT(*) AS 'Quantidade_Vendida', 
	ROUND(SUM(SalesAmount), 2) AS 'Receita_Total' 
FROM DimProduct 
	INNER JOIN FactSales 
		ON DimProduct.ProductKey = FactSales.ProductKey 
GROUP BY BrandName, ColorName 
GO

-- RESPOSTA
SELECT 	*,
	SUM(Quantidade_Vendida)OVER()AS 'Qtd Total de produtos vendidos'
FROM vwProdutos2
ORDER BY Marca


/* 2. Crie mais uma coluna na consulta anterior, incluindo o total de produtos vendidos para cada 
marca.  */
SELECT 	*,
	SUM(Quantidade_Vendida)OVER()AS 'Qtd Total de produtos vendidos',
	SUM(Quantidade_Vendida)OVER(PARTITION BY Marca)AS 'Qtd de venda por marca'
FROM vwProdutos2
ORDER BY Marca

/* 3. Calcule o % de participação do total de vendas de produtos por marca.  */

SELECT *,
	SUM(Quantidade_Vendida) OVER() AS 'Quantidade_Vendida_Total',
	SUM(Quantidade_Vendida) OVER(PARTITION BY Marca) AS 'Quantidade_Vendida_Total_Marca',
	FORMAT((CAST(SUM(Quantidade_Vendida) OVER(PARTITION BY Marca) AS FLOAT) / SUM(Quantidade_Vendida) OVER()),'0.00%') AS '% Participacao'
FROM 
	vwProdutos2

/*4. Crie uma consulta à View vwProdutos, selecionando as colunas Marca, Cor, 
Quantidade_Vendida e também criando uma coluna extra de Rank para descobrir a posição de 
cada Marca/Cor. Você deve obter o resultado abaixo. Obs: Sua consulta deve ser filtrada para 
que seja mostrada apenas a marca Contoso. */

SELECT
	Marca,
	Cor,
	Quantidade_Vendida,
	RANK() OVER(ORDER BY Quantidade_Vendida DESC) AS 'Ranking'
FROM vwProdutos2
WHERE Marca = 'Contoso'

/*  Exercício Desafio 1. 
Para responder os próximos 2 exercícios, você precisará criar uma View auxiliar. Diferente do 
que foi feito anteriormente, você não terá acesso ao código dessa view antes do gabarito. 
A sua view deve se chamar vwHistoricoLojas e deve conter um histórico com a quantidade de 
lojas abertas a cada Ano/Mês. Os desafios são: 
(1) Criar uma coluna de ID para essa View 
(2) Relacionar as tabelas DimDate e DimStore 
Dicas: 
1- A coluna de ID será criada a partir de uma função de janela. Você deverá se atentar a forma 
como essa coluna deverá ser ordenada, pensando que queremos visualizar uma ordem de 
Ano/Mês que seja: 2005/january, 2005/February... e não 2005/April, 2005/August... 
2- As colunas Ano, Mês e Qtd_Lojas correspondem, respectivamente, às seguintes colunas: 
CalendarYear e CalendarMon */

SELECT TOP(10)* FROM DimStore
SELECT TOP(10)* FROM DimDate

-- cria a view
GO
CREATE VIEW vwHistoricoLojas AS(
	SELECT DISTINCT
		ROW_NUMBER() OVER(ORDER BY d.CalendarMonth ASC) AS 'ID',
		d.CalendarMonth AS 'Mês/Ano',
		d.CalendarYear AS 'Ano',
		d.CalendarMonthLabel AS 'Mês',	
		COUNT(s.StoreKey) AS 'Qtde_Lojas'
	FROM DimDate d
		LEFT JOIN DimStore s
			ON d.DateKey= s.OpenDate
	GROUP BY d.CalendarMonth,d.CalendarYear,d.CalendarMonthLabel
)
GO
DROP VIEW vwHistoricoLojas

-- seleciona a view
SELECT * FROM vwHistoricoLojas


/* 5. A partir da view criada no exercício anterior, você deverá fazer uma soma móvel 
considerando sempre o mês atual + 2 meses para trás. */
USE ContosoRetailDW
SELECT * ,
	SUM(Qtde_Lojas) OVER (ORDER BY ID ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS 'Soma movel bimestral'
FROM vwHistoricoLojas


/* 6. Utilize a vwHistoricoLojas para calcular o acumulado de lojas abertas a cada ano/mês. */
SELECT *,
	SUM(Qtde_Lojas) OVER (ORDER BY ID ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS 'Qtde acumulado de lojas por mês/ano'
FROM vwHistoricoLojas


-----
Select
	vwHistoricoLojas.Ano,
	SUM(vwHistoricoLojas.Qtde_Lojas) as 'QtyLojasAbertas'
from vwHistoricoLojas
group by vwHistoricoLojas.Ano

/* Exercício Desafio 2  
Neste desafio, você terá que criar suas próprias tabelas e views para conseguir resolver os 
exercícios 7 e 8. Os próximos exercícios envolverão análises de novos clientes. Para isso, será 
necessário criar uma nova tabela e uma nova view. 
Abaixo, temos um passo a passo para resolver o problema por partes. 
PASSO 1: Crie um novo banco de dados chamado Desafio e selecione esse banco de dados 
criado. 
PASSO 2: Crie uma tabela de datas entre o dia 1 de janeiro do ano com a compra 
(DateFirstPurchase) mais antiga e o dia 31 de dezembro do ano com a compra mais recente.  
Obs1: Chame essa tabela de Calendario. 
Obs2: A princípio, essa tabela deve conter apenas 1 coluna, chamada data e do tipo DATE. 
PASSO 3: Crie colunas auxiliares na tabela Calendario chamadas: Ano, Mes, Dia, AnoMes e 
NomeMes. Todas do tipo INT. 
PASSO 4: Adicione na tabela os valores de Ano, Mês, Dia, AnoMes e NomeMes (nome do mês 
em português). Dica: utilize a instrução CASE para verificar o mês e retornar o nome certo. 
PASSO 5: Crie a View vwNovosClientes, que deve ter as colunas mostradas abaixo. 

*/

CREATE DATABASE Desafio
USE Desafio

CREATE TABLE Calendario(
data date
)

-- verificando datas
SELECT DateFirstPurchase
FROM ContosoRetailDW.dbo.DimCustomer
WHERE DateFirstPurchase IS NOT NULL
ORDER BY DateFirstPurchase  

---
ALTER TABLE ContosoRetailDW.dbo.DimCustomer
ALTER COLUMN DateFirstPurchase  DATE

----
SELECT DateFirstPurchase
FROM ContosoRetailDW.dbo.DimCustomer
WHERE DateFirstPurchase IS NOT NULL
ORDER BY DateFirstPurchase

DECLARE @varAnoInicial INT 
SET @varAnoInicial = YEAR((SELECT MIN(DateFirstPurchase) FROM ContosoRetailDW.dbo.DimCustomer WHERE DateFirstPurchase IS NOT NULL))


DECLARE @varAnoFinal INT= YEAR((SELECT MAX(DateFirstPurchase) FROM ContosoRetailDW.dbo.DimCustomer WHERE DateFirstPurchase IS NOT NULL))
--------

DECLARE @varDataInicial DATE = DATEFROMPARTS(@varAnoInicial,1,1)
DECLARE @varDataFinal DATE = DATEFROMPARTS(@varAnoFinal, 12,31)
----

WHILE @varDataInicial <= @varDataFinal
BEGIN
	INSERT INTO Calendario (data) VALUES  (@varDataInicial)
	SET @varDataInicial - DATEADD(DAY, 1, @varDataInicial)
END


ALTER TABLE Calendario(
ADD COLLUMNS
	ano int,
	mes int,
	dia int,
	anoMes int,
	nomeMes varchar(16)
)