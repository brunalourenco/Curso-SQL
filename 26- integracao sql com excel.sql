
USE AdventureWorksDW2014


GO
CREATE OR ALTER VIEW VENDAS_INTERNET_20132 AS
	SELECT 
		V.SalesOrderNumber AS id_venda,
		C.EnglishProductCategoryName AS categorai,
		CAST(V.OrderDate AS DATE) AS data_vedna,
		CONCAT(CL.FirstName,' ',CL.LastName) AS nome_cliente,
		CL.Gender AS genero,
		L.SalesTerritoryCountry AS pais,
		V.OrderQuantity AS qtde_vendas,
		ROUND(V.TotalProductCost,2) total_custo,
		ROUND(V.SalesAmount,2) AS total_receita
	
	FROM DimProductCategory C
	INNER JOIN DimProductSubcategory S 
		ON C.ProductCategoryKey = S.ProductSubcategoryKey
	INNER JOIN DimProduct P
		ON P.ProductSubcategoryKey = S.ProductSubcategoryKey
	INNER JOIN FactInternetSales V
		ON P.ProductKey = V.ProductKey
	INNER JOIN DimCustomer CL
		ON CL.CustomerKey = V.CustomerKey
	INNER JOIN DimSalesTerritory L
		ON L.SalesTerritoryKey = V.SalesTerritoryKey
	WHERE YEAR(OrderDate) = 2013
GO
-- MOSTRA CONTEUDO DA VIEW
SELECT * FROM VENDAS_INTERNET_20132





