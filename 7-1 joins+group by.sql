USE ContosoRetailDW

SELECT ProductKey, ProductName, ProductSubcategoryKey FROM DimProduct
SELECT ProductSubcategoryKey, ProductSubcategoryName  FROM DimProductSubcategory

EXERCICIOS
1. a) Faça um resumo da quantidade vendida (Sales Quantity) de acordo com o nome do canal 
de vendas (ChannelName). Você deve ordenar a tabela final de acordo com SalesQuantity, 
em ordem decrescente.

SELECT TOP(10) * FROM FactSales
SELECT * FROM DimChannel

SELECT 
	c.ChannelName AS 'Canal',
	SUM(s.SalesQuantity) AS 'Qtde vendida'
FROM FactSales s
INNER JOIN DimChannel c
ON s.channelKey = c.ChannelKey
GROUP BY c.ChannelName 
ORDER BY SUM(s.SalesQuantity) DESC


b) Faça um agrupamento mostrando a quantidade total vendida (Sales Quantity) e 
quantidade total devolvida (Return Quantity) de acordo com o nome das lojas 
(StoreName). 

SELECT 
	StoreName AS 'Loja',
	SUM(SalesQuantity) AS 'Total vendido',
	SUM(ReturnQuantity) AS 'Total Devolvido'
FROM
	FactSales
INNER JOIN DimStore
ON FactSales.StoreKey = DimStore.StoreKey
GROUP BY StoreName
ORDER BY StoreName



c) Faça um resumo do valor total vendido (Sales Amount) para cada mês 
(CalendarMonthLabel) e ano (CalendarYear). 

SELECT TOP(10) * FROM DimDate;

SELECT 
	CalendarYear AS 'Ano',
	CalendarMonthLabel AS 'Mês',
	SUM(SalesAmount) AS 'Faturamento Total'
FROM 
	FactSales
INNER JOIN DimDate
	ON FactSales.DateKey = DimDate.Datekey
GROUP BY CalendarYear, CalendarMonthLabel
ORDER BY CalendarYear,CalendarMonthLabel ASC

 -- clientes que mais compraram
 SELECT
	 DimCustomer.CustomerKey,
	 FirstName AS 'Nome',
	 LastName AS 'Sobrenome',
	 SUM(SalesQuantity) AS 'Qtde. Vendida'
FROM 
	FactOnlineSales
INNER JOIN DimCustomer
	ON FactOnlineSales.CustomerKey = DimCustomer.CustomerKey
WHERE CustomerType = 'Person'
GROUP BY DimCustomer.CustomerKey, FirstName, LastName
ORDER BY SUM(SalesQuantity) DESC


-- top 10 produtos comprados pelo cliente acima
SELECT TOP(10)
	ProductName AS 'Produto',
	SUM(SalesQuantity) AS  'Qtde Vendida'
FROM 
	FactOnlineSales
INNER JOIN DimProduct
	ON FactOnlineSales.ProductKey = DimProduct.ProductKey
WHERE CustomerKey = 7665
GROUP BY ProductName
ORDER BY SUM(SalesQuantity) DESC


-- agrupar da qte de produtos por subcategoria, para marca Contoso e cor Silver
use ContosoRetailDW;

SELECT
	s.ProductSubcategoryName AS 'Subcategoria',
	COUNT(*) AS 'Qtde. Produtos'
FROM 
	DimProduct p
INNER JOIN DimProductSubcategory s
ON p.ProductSubcategoryKey = s.ProductSubcategoryKey
WHERE BrandName = 'Contoso' AND ColorName = 'Silver'
GROUP BY ProductSubcategoryName
ORDER BY  COUNT(*)  DESC

