use ContosoRetailDW;

SELECT TOP(10)* FROM DimProduct;
SELECT TOP(10)* FROM DimProductSubcategory;

-- Selecionando colunas em comum entre as duas tabelas
SELECT 
	s.ProductSubcategoryKey AS 'ID Subcategoria',
	s.ProductSubcategoryName AS 'Subcategoria',
	p.ProductCategoryName AS 'Categoria'
FROM
	DimProductSubcategory s
LEFT JOIN DimProductCategory p
	ON s.ProductCategoryKey = p.ProductCategoryKey;

-- Selecione o nome do Continente e a Região
SELECT  TOP(10)* FROM DimStore
SELECT TOP(10)* FROM DimGeography


SELECT
	StoreKey AS 'ID Loja',
	StoreName AS 'Loja',
	EmployeeCount AS 'Qtde Funcionários',
	ContinentName AS 'Continente',
	RegionCountryName AS 'País'
FROM 
	DimStore l
LEFT JOIN DimGeography g
ON g.GeographyKey = l.GeographyKey



-- multiplos joins
SELECT TOP(10)* FROM DimProduct
SELECT TOP(10)* FROM DimProductCategory

SELECT
	p.ProductName,
	c.ProductCategoryDescription
FROM 
	DimProduct p
LEFT JOIN DimProductSubcategory s 
ON p.ProductSubcategoryKey = s.ProductSubcategoryKey
LEFT JOIN DimProductCategory c
ON s.ProductCategoryKey = c.ProductCategoryKey

-- cross join 
SELECT 
	DISTINCT BrandName,
	ChannelName
FROM
	DimProduct CROSS JOIN DimChannel
WHERE BrandName IN ('Contoso','Fabrikam', 'Litware')

--inner join
SELECT TOP(100)
	SalesKey,
	ChannelName,
	StoreName,
	ProductName,
	SalesAmount
FROM 
	FactSales
INNER JOIN DimChannel
	ON FactSales.channelKey = DimChannel.ChannelKey
INNER JOIN DimStore
	ON FactSales.StoreKey = DimStore.StoreKey
INNER JOIN DimProduct
	ON FactSales.ProductKey = DimProduct.ProductKey
ORDER BY SalesAmount DESC


