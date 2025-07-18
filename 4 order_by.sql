
-- SELECIONA 100 LOJAS COM MAIOR QTDE DE FUNCIONARIOS EM ORDEM DECRESCENTE 
SELECT TOP(100) * 
FROM DimStore
ORDER BY EmployeeCount DESC


-- SELECIONA PRODUTOS E CUSTOS EM ORDEM DECRESCENTE
SELECT 
	TOP(10) ProductName,
	UnitCost,
	Weight
FROM 
	DimProduct
ORDER BY UnitCost DESC, Weight DESC

-- FILTRAGEM DE DADOS COM WHERE
-- Produtos com preço unitário maior que 2000

SELECT 
	ProductName,
	UnitPrice,
	BrandName
FROM DimProduct
WHERE UnitPrice >= 2000

-- Produtos com marca com duas condições
	ProductName,
	UnitPrice,
	BrandName
FROM DimProduct
WHERE UnitPrice >= 2000 AND BrandName = 'Fabrikam'


-- Produtos com operador OR
SELECT 
	ProductName,
	UnitPrice,
	ColorName,
	BrandName
FROM DimProduct
WHERE BrandName='Contoso' OR ColorName ='White'


-- Produtos com operador OR
SELECT 
	ProductName,
	UnitPrice,
	ColorName,
	BrandName
FROM DimProduct
WHERE BrandName='Contoso' OR BrandName ='Fabrikam' OR BrandName='Litware'


-- Selecionando funcionarios com condição
SELECT *
FROM DimEmployee
WHERE NOT DepartmentName = 'Marketing'

-- Selecione todas as linhas de tabela de funcionarios com genero feminino e departamento Financeiro
SELECT *
FROM DimEmployee
WHERE Gender = 'F' AND DepartmentName = 'Finance'

-- Selecionar produtos da marca Contoso, cor Vermelha e preço unitario mario que 100
SELECT *
FROM DimProduct
WHERE BrandName='Contoso' AND ColorName ='Red' AND UnitPrice >= 100

-- Selecione dados de vendas na Europa exceto Italia
SELECT *
FROM DimSalesTerritory
WHERE SalesTerritoryGroup = 'Europe' AND NOT SalesTerritoryCountry='Italy'

-- Combinação de AND e OR
SELECT *
FROM DimProduct
WHERE (ColorName = 'Black' OR ColorName='Red') AND BrandName= 'Fabrikam'

