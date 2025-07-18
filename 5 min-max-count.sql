SELECT * 
FROM DimProduct

-- Contagem de produtos
SELECT COUNT(ProductName) AS 'Qtde Produtos'
FROM  DimProduct

-- Contagem de marcas únicas 
SELECT COUNT(DISTINCT Manufacturer) AS 'Marcas únicos'
FROM DimProduct

-- Mínimo e Máximo
SELECT 
	MAX(UnitCost) AS 'Custo Mínimo',
	MIN(UnitCost) AS 'Custo Máximo'

FROM DimProduct

-- Média
SELECT AVG(YearlyIncome) AS 'Salário dos clientes'
FROM DimCustomer


-- EXERCICIOS 

-- Qual a qtde vendida e devolvida para o canal Store
SELECT TOP(10) *
FROM FactSales

SELECT TOP(10) *
FROM DimChannel

SELECT 
	SUM(SalesQuantity) AS 'Qtde Vendida',
	SUM(ReturnQuantity) AS 'Qtde Devolvida'
FROM FactSales 
WHERE channelKey = 1

-- Qual a média salarial dos clientes com  ocupação professional?
SELECT AVG(YearlyIncome) AS 'Média Salarial'
FROM DimCustomer
WHERE Occupation = 'Professional'

--Qual a qtde  funcionarios tem a loja com mais e com menos funcionarios, nome da loja
SELECT 
	MAX(EmployeeCount) AS 'Qtde Máxima de Funcionários'
FROM DimStore

SELECT 
	TOP(1) StoreName AS 'Nome da Loja com mais funcionários'
FROM DimStore
ORDER BY EmployeeCount DESC

SELECT 
	MIN(EmployeeCount) AS 'Qtde Mínimo de Funcionários'
FROM DimStore


SELECT 
	TOP(1) StoreName AS 'Nome da Loja com menos funcionários', 
	EmployeeCount
FROM DimStore
WHERE EmployeeCount IS NOT NULL
ORDER BY EmployeeCount 


SELECT 
	TOP(1) StoreName AS 'Nome da Loja com mais funcionários', 
	EmployeeCount
FROM DimStore
WHERE EmployeeCount IS NOT NULL
ORDER BY EmployeeCount DESC

-- Qtde total de funcionários do sexo Feminino e Masculino
SELECT TOP(10) *
FROM DimEmployee

SELECT COUNT(FirstName) AS 'Qtde Feminino'
FROM DimEmployee
WHERE Gender = 'F'

SELECT COUNT(FirstName) AS 'Qtde Masculino'
FROM DimEmployee
WHERE Gender = 'M'

-- Funcionários mais antigos por Gênero
SELECT 
	TOP(1) FirstName AS 'Funcionário mais antigo',
	HireDate,
	EmailAddress
FROM DimEmployee
WHERE Gender = 'M'
ORDER BY HireDate ASC

-- Funcionários mais antigos por Gênero
SELECT 
	TOP(1) FirstName AS 'Funcinoária mais antiga',
	HireDate,
	EmailAddress
FROM DimEmployee
WHERE Gender = 'F'
ORDER BY HireDate ASC


-- Qtde distinta de cores de produtos, cores e marcas
SELECT TOP(10)*
FROM DimProduct

SELECT 
	COUNT(DISTINCT BrandName) AS 'Qtde única de marcas',
	COUNT(DISTINCT ClassName) AS 'Qtde unica de classe',
	COUNT(DISTINCT ColorName) AS 'Qtde unica de cores'
FROM DimProduct
