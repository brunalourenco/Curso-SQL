-- Selecione produtos das cores abaixo
SELECT *
FROM DimProduct
WHERE ColorName IN ('Silver', 'Blue', 'Red','White')

SELECT *
FROM DimEmployee