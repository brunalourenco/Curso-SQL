-- checa se um produto está com data de validade válida ou não

DECLARE @varDataVencimento DATETIME,
	    @varDataAtual DATETIME

SET @varDataVencimento = '10/03/2022'
SET @varDataAtual = '30/04/2020'

SELECT 
	CASE 
		WHEN @varDataAtual > @varDataVencimento THEN 'Produto vencido'
		ELSE 'Na validade'
	END


-- EXEMPLO 2
USE ContosoRetailDW

SELECT 
	CustomerKey AS 'ID cliente',
	FirstName AS 'Nome',
	Gender AS 'Sexo',
	CASE 
		WHEN Gender='M' THEN 'Masculino'
		ELSE 'Feminino' 
	END AS 'Sexo (CASE)'
FROM 
	DimCustomer

 --EXEMPLO 3
 SELECT 
	 FirstName,
	 Title,
	 SalariedFlag,
	 CASE 
		WHEN Title = 'Sales Group Manager' THEN 
			CASE 
				WHEN SalariedFlag = 1 THEN 0.3
				ELSE 0.2
			END
		WHEN Title = 'Sales Region Manager' THEN 0.15
		WHEN Title ='Sales State Manager' THEN 0.07
		ELSE 0.2
	END AS 'Bonus'
FROM 
DimEmployee

-- EXERCICIOS
USE ContosoRetailDW

SELECT TOP(10) * FROM DimProduct


SELECT
	ProductKey AS 'Id Produto',
	ProductName AS 'Nome Produto',
	ClassName AS 'Classe',
	UnitPrice,	
	CASE
		WHEN ClassName = 'Economy' THEN 0.05
		WHEN ClassName = 'Regular ' THEN 0.07
		ELSE 0.09	
	END AS '% desconto',
	CASE
		WHEN ClassName = 'Economy' THEN (1-0.05)*UnitPrice
		WHEN ClassName = 'Regular ' THEN (1-0.07)*UnitPrice
		ELSE (1-0.09)*UnitPrice	
	END AS 'Preco com Desconto'
	
FROM
	DimProduct 

	--b) USANDO VARIAVEIS
	DECLARE @varDescontoEconomy FLOAT, @varDescontoRegular FLOAT,@varDescontoDeluxe FLOAT
	SET @varDescontoEconomy = 0.05
	SET @varDescontoRegular = 0.07
	SET @varDescontoDeluxe = 0.09

	SELECT
	ProductKey AS 'Id Produto',
	ProductName AS 'Nome Produto',
	ClassName AS 'Classe',
	UnitPrice AS 'Preco Unitario',	
	CASE
		WHEN ClassName = 'Economy' THEN @varDescontoEconomy
		WHEN ClassName = 'Regular ' THEN @varDescontoRegular
		ELSE @varDescontoDeluxe	
	END AS '% desconto',
	CASE
		WHEN ClassName = 'Economy' THEN (1-@varDescontoEconomy)*UnitPrice
		WHEN ClassName = 'Regular ' THEN (1-@varDescontoRegular)*UnitPrice
		ELSE (1-@varDescontoDeluxe)*UnitPrice	
	END AS 'Preco com Desconto'
	
FROM
	DimProduct

-- 2
SELECT TOP(10) * FROM DimProduct

SELECT 
	BrandName AS 'Marca',
	COUNT(BrandName) AS 'Qtde de produtos',
	CASE
		WHEN COUNT(BrandName) > 500 THEN 'A'
		WHEN COUNT(BrandName)>= 100 AND COUNT(BrandName)<=500 THEN 'B'
		ELSE 'C'
	END AS 'Categoria'
FROM 
	DimProduct
GROUP BY BrandName
ORDER BY COUNT(BrandName) DESC

--3)
SELECT TOP(10) * FROM DimStore

SELECT 
	StoreName,
	EmployeeCount AS 'Qtde funcionários',
	CASE
		WHEN EmployeeCount>= 50  THEN 'Acima de 50 funcionários'
		WHEN EmployeeCount>= 40  THEN 'Entre 40 e 50 funcionários'
		WHEN EmployeeCount>= 30  THEN 'Entre 30 e 40 funcionários'
	    WHEN EmployeeCount>= 20  THEN 'Entre 20 e 30 funcionários'
		WHEN EmployeeCount>= 10  THEN 'Entre 10 e 20 funcionários'
		ELSE 'Abaixo de 10 funcionários'		
	END AS 'Categoria'
FROM 
	DimStore
GROUP BY StoreName,EmployeeCount 
ORDER BY EmployeeCount DESC

--4)
SELECT TOP(10) * FROM DimProduct
SELECT TOP(10) * FROM DimProductSubcategory


SELECT
	ProductSubcategoryName AS 'Subcategoria', 
	--AVG(Weight) AS 'Peso Médio Subcategoria',
	ROUND(AVG(Weight) *100,2) AS 'Peso Total Subcategoria', -- considerando que há 100 produtos de cada subcategoria
	CASE
		WHEN (AVG(Weight)*100) >= 1000 THEN 'Rota 2'
		ELSE 'Rota 1'
	END AS 'Rota'
FROM 
	DimProductSubcategory s	
INNER JOIN DimProduct p
	ON p.ProductSubcategoryKey = s.ProductSubcategoryKey
WHERE Weight IS NOT NULL
GROUP BY ProductSubcategoryName
ORDER BY AVG(Weight)*100 DESC

--5)
SELECT TOP(10) * FROM DimCustomer

SELECT
	FirstName AS 'Nome',
	Gender AS 'Sexo',
	TotalChildren AS 'Qtde Filhos',
	EmailAddress AS 'Email',
	CASE
		WHEN Gender = 'F' AND TotalChildren> 0 THEN 'Sorteio Mãe do Ano'
		WHEN Gender = 'M' AND TotalChildren> 0 THEN 'Sorteio Pai do Ano'
		ELSE 'Caminhão de Prêmios'
	END AS 'Ação de Marketing'

FROM DimCustomer
WHERE FirstName IS NOT NULL

--6)
SELECT TOP(10) * FROM DimStore

SELECT 
	StoreName,
	OpenDate,
	CloseDate,
	CASE
		WHEN CloseDate IS NULL THEN DATEDIFF(DAY,OpenDate, GETDATE())
		ELSE DATEDIFF(DAY,OpenDate, CloseDate)
	END 'Qtde de dias em atividade'
FROM DimStore 