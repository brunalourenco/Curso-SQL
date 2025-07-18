-- seleciona top 100 produtos e ordena pela quantidade vendida
SELECT 
	TOP(100) *
FROM 
	FactSales
ORDER BY SalesQuantity DESC


-- top 10 produtos com o mesmo preco ordenados pelo peso do produto
SELECT TOP(10) *
FROM DimProduct
ORDER BY UnitPrice DESC, Weight , AvailableForSaleDate ASC

-- 
SELECT 
	ProductName AS 'Nome do Produto',
	Weight AS 'Peso'
FROM DimProduct
WHERE Weight >= 100
ORDER BY Weight 

-- seleciona lojas ativas
SELECT 
	StoreName AS 'Nome da Loja',
	OpenDate AS 'Data de Abertura',
	EmployeeCount AS 'Qtde funcionários'
FROM
	DimStore
WHERE StoreType = 'Store' AND Status='On'

-- Dados de aniversário de clientes - amostar 10 clientes
SELECT TOP(10)
	CustomerKey AS 'ID_cliente',
	FirstName AS 'Nome_cliente',
	EmailAddress AS 'Email', 
	BirthDate AS 'Data_Aniversario'
FROM dbo.DimCustomer


-- 100 primeiros clientes
SELECT TOP(100) *
FROM dbo.DimCustomer


-- Os primeiros 20% de clientes da história 
SELECT TOP(20) PERCENT *
FROM dbo.DimCustomer


--  retornar apenas as 100 primeiras linhas
SELECT TOP(100)
	CustomerKey AS 'ID_cliente',
	FirstName AS 'Nome_cliente',
	EmailAddress AS 'Email', 
	BirthDate AS 'Data_Aniversario'
FROM dbo.DimCustomer


-- dados de fornecedores para contato
SELECT DISTINCT  
	Manufacturer AS 'Fornecedor'
FROM dbo.DimProduct


--produto registrado na base de produtos que ainda não tenha sido vendido
SELECT TOP(10) *
FROM dbo.FactSales

SELECT DISTINCT ProductKey 
FROM dbo.FactSales