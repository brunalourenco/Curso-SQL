USE ContosoRetailDW

-- CONSULTA COMUM
SELECT 
	BRANDNAME AS Marca,
	COUNT(PRODUCTKEY) AS Total_produtos
FROM DIMPRODUCT
GROUP BY BRANDNAME


-- CONSULTA COM PIVOT TABLE - NÃO AUTOMATIZADA
SELECT * FROM (
-- SELECIONA COLUNAS NECESSARIAS
SELECT 
	BRANDNAME,
	PRODUCTKEY 
FROM DIMPRODUCT)AS DADOS
PIVOT(
-- CALCULO A SER FEITO
	COUNT(PRODUCTKEY)
	FOR BRANDNAME
	IN( [Northwind Traders]
		,[Contoso]
		,[Tailspin Toys]
		,[Adventure Works]
		,[Southridge Video]
		,[Wide World Importers]
		,[The Phone Company]
		,[Fabrikam]
		,[Litware]
		,[A. Datum]
		,[Proseware] )
)AS Tabela_pivotada


-- BUSCANDO OS NOMES DAS MARCAS
SELECT DISTINCT ',['+TRIM(BRANDNAME)+']'
FROM DIMPRODUCT

--
USE ContosoRetailDW
SELECT 
	DEPARTMENTNAME,
	COUNT(EMPLOYEEKEY) AS QUANTIDADE
FROM DIMEMPLOYEE
GROUP BY DEPARTMENTNAME

-- COM PIVOT TABLE AUTOMATICO
SELECT * FROM 
	(	SELECT 
		EMPLOYEEKEY,
		DEPARTMENTNAME
	FROM DimEmployee
	)AS DADOS
	PIVOT(
	COUNT(EMPLOYEEKEY)
	FOR DEPARTMENTNAME
	IN( [Document Control]
		,[Engineering]
		,[Executive]
		,[Facilities and Maintenance]
		,[Finance]
		,['Human Resources Contral]
		,[Human Resources]
		,[Information Services]
		,[Marketing]
		,[Production Control]
		,[Production]
		,[Purchasing]
		,[Quality Assurance]
		,[Research and Development]
		,[Sales]
		,[Shipping and Receiving]
		,[Tool Design])
	) AS TABELA_PIVOTADA


-- BUSCANDO OS NOMES DAS COLUNAS
-- COLOCA OS NOMES DAS COLUNA DENTRO DE []

SELECT DISTINCT 
	','+ QUOTENAME(TRIM(DEPARTMENTNAME))
FROM DIMEMPLOYEE

--- TABELA PIVOTADA COM ADICAO DE LINHA
SELECT * FROM 
	(SELECT 
		EMPLOYEEKEY,
		DEPARTMENTNAME,
		YEAR(HIREDATE) AS ANO
	FROM DimEmployee
	)AS DADOS
PIVOT(
	COUNT(EMPLOYEEKEY)
	FOR DEPARTMENTNAME
	IN( [Document Control]
		,[Engineering]
		,[Executive]
		,[Facilities and Maintenance]
		,[Finance]
		,['Human Resources Contral]
		,[Human Resources]
		,[Information Services]
		,[Marketing]
		,[Production Control]
		,[Production]
		,[Purchasing]
		,[Quality Assurance]
		,[Research and Development]
		,[Sales]
		,[Shipping and Receiving]
		,[Tool Design])
) AS PIVOTADA

	-----ORDENANDO POR ANO
SELECT * FROM 
	(SELECT 
		EMPLOYEEKEY,
		DEPARTMENTNAME,
		YEAR(HIREDATE) AS ANO
	FROM DimEmployee
	)AS DADOS
PIVOT(
	COUNT(EMPLOYEEKEY)
	FOR DEPARTMENTNAME
	IN( [Document Control]
		,[Engineering]
		,[Executive]
		,[Facilities and Maintenance]
		,[Finance]
		,['Human Resources Contral]
		,[Human Resources]
		,[Information Services]
		,[Marketing]
		,[Production Control]
		,[Production]
		,[Purchasing]
		,[Quality Assurance]
		,[Research and Development]
		,[Sales]
		,[Shipping and Receiving]
		,[Tool Design])
) AS PIVOTADA
ORDER BY ANO DESC


-- ORDENANDO POR ORDEM ALFABETICA

SELECT DISTINCT 
	','+ QUOTENAME(TRIM(DEPARTMENTNAME))+','
FROM DIMEMPLOYEE 
ORDER BY ','+ QUOTENAME(TRIM(DEPARTMENTNAME))+','

-- SELECIONANDO COLUNAS AUTOMATICAMENTE
-- CRIA VARIAVEL PARA SALVAR O NOME DAS COLUNAS
DECLARE @NOMECOLUNAS NVARCHAR(MAX) = ''
DECLARE @PIVOTAGEM_AUTOMATICA NVARCHAR(MAX)=''

SELECT @NOMECOLUNAS += QUOTENAME(TRIM(DEPARTMENTNAME))+','
FROM (
	SELECT DISTINCT
		DEPARTMENTNAME
	FROM DIMEMPLOYEE
)AS aux 

SET @NOMECOLUNAS = LEFT(@NOMECOLUNAS, LEN(@NOMECOLUNAS)-1)

PRINT @NOMECOLUNAS

SET @PIVOTAGEM_AUTOMATICA =
-- CRIA TABELA COM PIVOTAGEM AUTOMATICA
'SELECT * FROM
	(SELECT 
		EMPLOYEEKEY,
		YEAR(HIREDATE) AS ANO,
		DATENAME(MM, HIREDATE) AS MES,
		DEPARTMENTNAME
	FROM
		DIMEMPLOYEE )AS DADOS
PIVOT(
	COUNT(EMPLOYEEKEY)
	FOR DEPARTMENTNAME
	IN ('+ @NOMECOLUNAS +')
) AS PIVOTADO
ORDER BY ANO DESC'

--'' TRANSFORMA OS COMANDOS SQL EM TEXTO E CONCATENA COM A VARIAVEL

-- A SP ABAIXO É AUTOMÁTICA DO SQL
EXECUTE SP_EXECUTESQL @PIVOTAGEM_AUTOMATICA
