use ContosoRetailDW

SELECT TOP(100)* FROM FactSales;

SELECT TOP(100) * FROM DimDate;

SELECT 
	CalendarYear AS 'Ano',
	SUM(SalesQuantity) AS 'Total_Vendido'
FROM
	FactSales
INNER JOIN DimDate
	ON FactSales.DateKey = DimDate.DateKey
GROUP BY CalendarYear


SELECT 
	CalendarYear AS 'Ano',
	SUM(SalesQuantity) AS 'Total Vendido'
FROM
FactSales
INNER JOIN DimDate
 ON FactSales.DateKey = DimDate.Datekey
WHERE CalendarMonthLabel = 'January'
GROUP BY CalendarYear
HAVING SUM(SalesQuantity) >= 12000
ORDER BY SUM(SalesQuantity)