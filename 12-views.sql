USE ContosoRetailDW

-- cria a view
GO
CREATE VIEW vwProdutos AS
SELECT 
	ProductKey AS 'ID Produto',
	ProductName AS 'Nome do Produto',
	ProductSubcategoryKey AS 'ID Subcategoria',
	BrandName AS 'Marca',
	UnitPrice AS 'Preco'
FROM 
	DimProduct
GO

SELECT * FROM vwProdutos

----------------

-- Cria a view
GO
CREATE VIEW vwClientes AS
SELECT 
	FirstName AS 'Nome',
	EmailAddress AS 'Email',
	BirthDate AS 'Data de Nascimento'
FROM 
	DimCustomer
GO

-- Seleciona dados da View
SELECT * FROM vwClientes

-------------------

-- Alterando a view Clientes
GO
ALTER VIEW vwClientes AS
SELECT 
	FirstName AS 'Nome',
	EmailAddress AS 'Email',
	BirthDate AS 'Data de Nascimento',
	Gender AS 'Sexo'
FROM 
	DimCustomer
WHERE Gender = 'F'
GO

-- Seleciona dados da View
SELECT * FROM vwClientes

--------
-- Excluir VIEWS
DROP VIEW vwProdutos

--------
-- EXERCICIOS
--1)
--a)
GO
CREATE VIEW vwProdutos AS
SELECT
	ProductName,
	ColorName,
	UnitPrice,
	UnitCost
FROM 
	DimProduct
GO

-- seleciona view
SELECT * FROM vwProdutos

--b)
GO
CREATE VIEW vwFuncionarios AS
SELECT 
	StoreKey,
	StoreName,
	OpenDate
FROM
	DimStore
GO

-- seleciona view
SELECT * FROM vwFuncionarios


--c)
GO
CREATE VIEW vwLojas AS
SELECT 
	StoreKey,
	StoreName,
	OpenDate
FROM
	DimStore
GO

SELECT * FROM vwLojas

SELECT TOP(10) * FROM DimCustomer

--2)
SELECT
	FirstName +' '+ LastName AS 'Nome Completo',
	CASE
		WHEN Gender = 'F' THEN 'Feminino'
		ELSE 'Masculino'
	END AS 'Gênero',
	EmailAddress AS 'Email',
	FORMAT(YearlyIncome, 'C', 'pt-BR') AS 'Renda Anual'
FROM 
	DimCustomer


--3)
--a)
GO
CREATE VIEW vwLojasAtivas AS
SELECT *
FROM DimStore
WHERE Status ='On'
GO

SELECT * FROM vwLojasAtivas


--b)
SELECT * FROM DimEmployee

GO
CREATE VIEW vwFuncionariosMKT AS
SELECT 
	FirstName,
	EmailAddress,
	DepartmentName
FROM
	DimEmployee
WHERE DepartmentName = 'Marketing'
GO

SELECT * FROM vwFuncionariosMKT

--c)
GO
CREATE VIEW vwContosoLitwareSilver AS
SELECT *
FROM DimProduct
WHERE BrandName IN('Contoso','Litware') AND ColorName='Silver'
GO

SELECT * FROM vwContosoLitwareSilver

--4)
SELECT TOP(10)* FROM FactSales
SELECT TOP(10)* FROM DimProduct

GO
ALTER VIEW vwTotalVendidoPedidos AS
SELECT
    p.ProductName,
	s.SalesQuantity AS 'Quantidade Vendida'
FROM 
	FactSales s
INNER JOIN DimProduct p
	ON s.ProductKey = p.ProductKey
GROUP BY p.ProductName, s.SalesQuantity
GO

SELECT * 
FROM vwTotalVendidoPedidos

--5)
--a) 
GO
ALTER VIEW vwProdutos AS
SELECT
	ProductName,
	ColorName,
	UnitPrice,
	UnitCost,
	BrandName
FROM 
	DimProduct
GO

-- seleciona view
SELECT * FROM vwProdutos


--b)
SELECT * FROM DimEmployee

GO
ALTER VIEW vwFuncionariosMKT AS
SELECT 
	FirstName,
	EmailAddress,
	DepartmentName,
	Gender
FROM
	DimEmployee
WHERE DepartmentName = 'Marketing' AND Gender='F'
GO

SELECT * FROM vwFuncionariosMKT

--c)
GO
ALTER VIEW vwLojas AS
SELECT 
	StoreKey,
	StoreName,
	OpenDate
FROM
	DimStore
WHERE Status='On'
GO

SELECT * FROM vwLojas

--6)
--a)
GO
CREATE VIEW vwTotalProdutosMarca AS
 SELECT 
	 BrandName AS 'Marca',
	 COUNT(ProductKey) AS 'Qtde de produtos'
 FROM 
	DimProduct
GROUP BY BrandName
GO

SELECT * FROM vwTotalProdutosMarca

--b)
GO
ALTER VIEW vwTotalProdutosMarca AS
 SELECT 
	 BrandName AS 'Marca',
	 COUNT(ProductKey) AS 'Qtde de produtos',
	 SUM(Weight) AS 'Peso'
 FROM 
	DimProduct
GROUP BY BrandName
GO

SELECT * FROM vwTotalProdutosMarca

--c)
DROP VIEW vwTotalProdutosMarca