-- Verifica se existe nos dados MP3 Player
SELECT *
FROM Dimproduct
WHERE ProductName LIKE '%MP3 Player%'


-- seleciona dados da descrição do produto que começa comType
SELECT *
FROM DimProduct
WHERE ProductDescription LIKE 'Type%'

-- seleciona dados de intervalo
SELECT *
FROM DimProduct
WHERE UnitPrice BETWEEN 50 AND 100


-- seleciona dados que não estam no intervalo
SELECT *
FROM DimProduct
WHERE UnitPrice NOT BETWEEN 50 AND 100

-- seleciona dados que não estam no intervalo
SELECT *
FROM DimEmployee
WHERE HireDate BETWEEN '2000-01-01' AND '2000-12-31'

-- seleciona dados com valores nulos
SELECT *
FROM DimCustomer
WHERE CompanyName IS NULL

-- seleciona dados que não tem valores nulos
SELECT *
FROM DimCustomer
WHERE CompanyName IS NOT NULL

