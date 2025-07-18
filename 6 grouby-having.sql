USE ContosoRetailDW


SELECT TOP(10) *
FROM DimProduct


-- Usando o groupby
SELECT
	BrandName,
	COUNT(ProductKey) AS 'Qtde total'
FROM DimProduct
GROUP BY BrandName


-- Total de funcionarios por tipo de loja
SELECT TOP(10) *
FROM DimStore

SELECT
	StoreType,
	SUM(EmployeeCount) AS 'Qtde funcionários'
FROM DimStore
GROUP BY 


-- media de custo dos produtos por marca
SELECT TOP(10) * 
FROM DimProduct

SELECT 
	BrandName, 
	AVG(UnitCost) AS 'media de preco'
FROM DimProduct
GROUP BY BrandName


SELECT 
	ClassName,
	MAX(UnitPrice) AS 'Preço Máximo',
	AVG(UnitPrice) AS 'Preço Médio',
	MIN(UnitPrice) AS 'Preço Mínimo'
FROM DimProduct
GROUP BY ClassName

USE ContosoRetailDW

-- qtde conta por tipo de loja
SELECT 
	StoreType,
	SUM(EmployeeCount)AS 'Qtde conta'
FROM DimStore
GROUP BY 
	StoreType
ORDER BY 
'Qtde conta' DESC

-- preco maximo por classe de produto
SELECT 
	ClassName,
	MAX(UnitPrice) AS 'Preco maximo'
FROM 
	DimProduct
WHERE BrandName = 'Contoso'
GROUP BY ClassName
ORDER BY 'Preco Maximo'DESC


-- Filtra o resultado do GROUP BY
SELECT 
	BrandName AS 'Marca',
	COUNT(BrandName) AS 'Total por Marca'
FROM 
	DimProduct
WHERE ClassName = 'Economy' -- Filtra a tabela original antes do agrupamento
GROUP BY BrandName 
HAVING COUNT(BrandName)>= 200 -- Filtra a tabela depois do agrupamento

-- EXERCICIOS
SELECT TOP(10) * 
FROM FactSales

1- A)
SELECT 
	channelKey AS 'Canal',
	SUM(SalesQuantity) AS 'Qtde vendas'
FROM FactSales
GROUP BY channelKey
ORDER BY SUM(SalesQuantity) DESC

B) 
SELECT 
	StoreKey,
	SUM(SalesQuantity) AS 'Qtde Vendida',
	SUM(ReturnQuantity) AS 'Qtde Devolvida'
FROM FactSales
GROUP BY StoreKey

c) Faturamento por canal para o ano de 2007
SELECT
	ChannelKey,
	SUM(SalesAmount) AS 'Vendas'
FROM FactSales
WHERE DateKey BETWEEN '20070101' AND '20071231'
GROUP BY ChannelKey
ORDER BY SUM(SalesAmount)


2- A)
SELECT 
	ProductKey,
	SUM(SalesAmount) AS 'Faturamento'
FROM FactSales
GROUP BY ProductKey
HAVING SUM(SalesAmount) >= 5000000
ORDER BY SUM(SalesAmount) DESC

B)
SELECT TOP(10)
	ProductKey,
	SUM(SalesAmount) AS 'Vendas'
FROM FactSales
GROUP BY ProductKey
ORDER BY SUM(SalesAmount) DESC

3 - A)
SELECT TOP(10) * 
FROM FactOnlineSales

SELECT TOP(1)
	 CustomerKey,
	 SUM(SalesQuantity) AS 'Qtde pedidos'
FROM FactOnlineSales
GROUP BY CustomerKey
ORDER BY SUM(SalesQuantity) DESC

B) 

SELECT TOP(3)
	ProductKey,	
	SUM(SalesQuantity) AS 'Qtde de produtos'
FROM FactOnlineSales
WHERE CustomerKey = 19037
GROUP BY ProductKey
ORDER BY SUM(SalesQuantity) DESC


USE ContosoRetailDW
4 A) -- agrupamento por qtde total e marca
SELECT 
	BrandName AS 'Marca',
	COUNT(BrandName) AS 'Qtde de produtos'
FROM
	DimProduct
GROUP BY BrandName
ORDER BY COUNT(BrandName) DESC

B)
SELECT 
	ClassName AS  'Classe do Produto',
	AVG(UnitPrice) AS 'Média de Preço'
FROM 
	DimProduct
GROUP BY ClassName


5) agrupar por cor e peso total por produto
SELECT TOP (10) * FROM DimProduct

SELECT 
	ColorName AS 'Cor',
	SUM(Weight) AS 'Peso Total'
FROM 
	DimProduct
GROUP BY ColorName

6 - A)
SELECT 
	StockTypeName AS 'Tipo de estoque',
	SUM(Weight) AS 'Peso Total'
FROM DimProduct
WHERE BrandName = 'Contoso'
GROUP BY StockTypeName
ORDER BY SUM(Weight) DESC;

B)
SELECT
	BrandName AS 'Marca',
	COUNT(DISTINCT ColorName) AS 'Qtde Cor'
FROM
	DimProduct
GROUP BY BrandName


SELECT 
	DISTINCT ColorName as 'Color'
FROM 
	DimProduct
WHERE BrandName='Contoso'


7)
SELECT 
	Gender AS 'Sexo',
	COUNT(Gender) AS 'Qtde Total de clientes',
	AVG(YearlyIncome) AS 'Média Salarial'
FROM 
	DimCustomer
WHERE Gender IS NOT NULL
GROUP BY Gender;

10)
SELECT TOP (10) * FROM DimEmployee

SELECT
	Title AS 'Cargo',
	SUM(VacationHours) AS 'Horas Totais'
FROM
	 DimEmployee
WHERE
	Gender = 'F' AND DepartmentName IN('Production','Marketing','Engineering','Finance')
	AND HireDate Between '1999-01-01' AND '2000-12-31'
GROUP BY Title
