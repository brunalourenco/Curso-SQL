
-- Trabalhando com variáveis

-- Cria as variaveis
DECLARE @quantidade INT
DECLARE @preco FLOAT

-- seta valores para as variaveis
SET @quantidade = 12
SET @preco= 8.96

SELECT @quantidade * @preco AS 'total'

-- Trabalhando com variaveis e banco de dados
USE ContosoRetailDW

-- cria a variavel
DECLARE @varDesconto FLOAT

-- seta uma valor
SET @varDesconto = 0.20

-- seleciona dados no banco de dados
SELECT 
	ProductKey AS 'ID',
	ProductName AS 'Nome do Produto',
	UnitPrice AS 'Preço Unitário',
	ROUND(UnitPrice *(1-@varDesconto),2) AS 'Preço com Desconto'
FROM 
	DimProduct


	-- Trabalhando variaveis com banco de dados e UNION
-- cria variavel
DECLARE @varData DATETIME
SET @varData= '01/01/1980'

SELECT 
	FirstName AS 'Nome',
	LastName AS 'Sobrenome',
	BirthDate AS 'Nascimento',
	'Cliente' AS 'Tipo'
FROM 
	DimCustomer
WHERE BirthDate >= @varData

UNION

SELECT
	FirstName AS 'Nome',
	LastName AS 'Sobrenome',
	BirthDate AS 'Nascimento',
	'Funcionário' AS 'Tipo'
FROM 
	DimEmployee
WHERE BirthDate >= @varData
ORDER BY Nascimento
