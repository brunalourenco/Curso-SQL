
--SELECIONA O BANCO DE DADOS
USE ContosoRetailDW

-- Subquery
SELECT *
FROM DimProduct
WHERE UnitCost >= (SELECT AVG(UnitCost) FROM DimProduct)


-- exemplo 2
SELECT * FROM DimProduct
WHERE ProductSubcategoryKey=
	(SELECT ProductSubcategoryKey FROM DimProductSubcategory 
		WHERE ProductSubcategoryName = 'Televisions')

-- exemplo 3
-- cria tabela
CREATE TABLE funcionarios(
id_funcionario INT,
nome VARCHAR(50),
idade INT,
sexo VARCHAR(50)
)

-- inserir dados
INSERT INTO funcionarios(id_funcionario, nome, idade, sexo)
VALUES
(1,'Julia',20, 'F'),
(2,'Daniel', 21, 'M'),
(3,'Amanda', 22, 'F'),
(4,'Pedro',23,'M'),
(5,'André',24, 'M'),
(6,'Luisa',25,'F')

--seleciona dados
SELECT * FROM funcionarios

-- seleciona funcionarios do sexo Masculino (utilizando a coluna de idade)
SELECT *
FROM funcionarios 
WHERE idade IN (
	SELECT idade
	FROM funcionarios
	WHERE sexo='M')

	-- outra forma
SELECT *
FROM funcionarios 
WHERE idade = ANY (SELECT idade FROM funcionarios WHERE sexo='M')

-- outros exemplos

-- ANY = qualquer, ou
SELECT *
FROM funcionarios 
WHERE idade >= ANY (SELECT idade FROM funcionarios WHERE sexo='M')

-- ALL = maior que o maximo ou menor que o minimo
SELECT *
FROM funcionarios 
WHERE idade > ALL (SELECT idade FROM funcionarios WHERE sexo='M')

-- EXISTS
SELECT COUNT(*) AS 'Total produtos'
FROM DimProduct

SELECT TOP(100)  * FROM FactSales

SELECT 
	ProductKey,
	ProductName
FROM 
	DimProduct
WHERE EXISTS(
	SELECT
		ProductKey
	FROM 
		FactSales
	WHERE 
		DateKey = '01/01/2007'
		AND FactSales.ProductKey = DimProduct.ProductKey
)

-- subquery dentro do select
USE ContosoRetailDW

-- retornar tabela com todos os produtos (ID e Nome) e Qtde total de vendas

SELECT
	ProductKey,
	ProductName,
	(SELECT COUNT(ProductKey) FROM FactSales WHERE FactSales.ProductKey = DimProduct.ProductKey)AS 'Qtde vendas'
FROM
	DimProduct

-- retornar a qtde total de produtos da marca Contoso
SELECT 
	COUNT(*)
FROM 
	(SELECT * FROM DimProduct WHERE BrandName='Contoso') AS Produto

--ou
SELECT 
COUNT(*)
FROM DimProduct
WHERE BrandName = 'Contoso'

-- Descubra os nomes dos clientes que ganham o segundo maior salario
SELECT *
FROM 
	DimCustomer
WHERE 
	CustomerType = 'Person'
ORDER BY YearlyIncome DESC

----
SELECT TOP(2)*
FROM 
	DimCustomer
WHERE 
	CustomerType = 'Person'
ORDER BY YearlyIncome DESC


--- mostra dados do 2º melhor salario
SELECT  
	CustomerKey,
	FirstName, 
	YearlyIncome
FROM 
	DimCustomer
WHERE YearlyIncome = (
		SELECT 			
			MAX(YearlyIncome)
		FROM 
			DimCustomer
		WHERE YearlyIncome < (
				SELECT
					MAX(YearlyIncome)
				FROM 
					DimCustomer
				WHERE CustomerType = 'Person'
				)
)


--- CTE
WITH cte_total_produtos_por_marca AS (
SELECT 
	BrandName,
	COUNT(*) AS  'Total'
FROM 
	DimProduct
GROUP BY 
	BrandName
)

SELECT AVG(Total) FROM cte_total_produtos_por_marca


--- EXERCICIOS

/* 1. Para fins fiscais, a contabilidade da empresa precisa de
uma tabela contendo todas as vendas referentes à loja
‘Contoso Orlando Store’. Isso porque essa loja encontra-se 
em uma região onde a tributação foi modificada recente.

Portanto, crie uma consulta ao Banco de Dados para obter uma tabela FactSales contendo todas as vendas desta loja.
*/

USE ContosoRetailDW

SELECT
	StoreKey,
	StoreName,
	(SELECT SUM(SalesAmount) AS 'Total Vendas'
	FROM FactSales
	INNER JOIN DimStore.StoreKey = FactSales.StoreKey
	)
FROM 
	DimStore
WHERE StoreName ='Contoso Orlando Store'

-- Correção do prof
SELECT  * 
FROM FactSales
WHERE StoreKey = (
	SELECT StoreKey
	FROM DimStore
	WHERE StoreName ='Contoso Orlando Store'
	)

/* 2. O setor de controle de produtos quer fazer uma análise para descobrir quais são os produtos que possuem um UnitPrice maior que o UnitPrice do produto de ID igual a 1893.
a) A sua consulta resultante deve conter as colunas ProductKey, ProductName e UnitPrice da tabela DimProduct.
b) Nessa query você também deve retornar uma coluna extra, que informe o UnitPrice do produto 1893. */

--a e b)
SELECT
	ProductKey,
	ProductName,
	UnitPrice,
	(
		SELECT UnitPrice
		FROM DimProduct
		WHERE ProductKey=1893
		) AS 'UnitPrice - Product ID 1893'		
FROM 
	DimProduct
WHERE UnitPrice > (
	SELECT UnitPrice
	FROM DimProduct
	WHERE ProductKey=1893
	)

/* 3. A empresa Contoso criou um programa de bonificação chamado “Todos por 1”. Este programa consistia no seguinte: 1 funcionário seria escolhido ao final do ano como o funcionário destaque, só que a bonificação seria recebida por todos da área daquele funcionário em particular. O objetivo desse programa seria o de incentivar a colaboração coletiva entre os funcionários de uma mesma área. Desta forma, o funcionário destaque beneficiaria não só a si, mas também a todos os colegas de sua área.
Ao final do ano, o funcionário escolhido como destaque foi o Miguel Severino. Isso significa que todos os funcionários da área do Miguel seriam beneficiados com o programa.
O seu objetivo é realizar uma consulta à tabela DimEmployee e retornar todos os funcionários da área “vencedora” para que o setor Financeiro possa realizar os pagamentos das bonificações. */

SELECT *
FROM DimEmployee
WHERE DepartmentName = (
	SELECT 
	DepartmentName	
	FROM DimEmployee
	WHERE CONCAT(FirstName,' ', LastName)  = 'Miguel Severino'
	)


/*4. Faça uma query que retorne os clientes que recebem um salário anual acima da média. A sua query deve retornar as colunas CustomerKey, FirstName, LastName, EmailAddress e YearlyIncome.
Obs: considere apenas os clientes que são 'Pessoas Físicas'. */

SELECT 
	CustomerKey,
	FirstName,
	LastName,
	EmailAddress,
	YearlyIncome,
	Gender
FROM DimCustomer
WHERE CustomerType ='Person'
AND YearlyIncome > (
		SELECT AVG(YearlyIncome) AS 'Media de salario'
		FROM DimCustomer
		WHERE CustomerType = 'Person')


-- SELECT TOP(10) * FROM DimCustomer

/* 5. A ação de desconto da Asian Holiday Promotion foi uma das mais bem sucedidas da empresa. Agora, a Contoso quer entender um pouco melhor sobre o perfil dos clientes que compraram produtos com essa promoção.
Seu trabalho é criar uma query que retorne a lista de clientes que compraram nessa promoção. */

--SELECT TOP(10) * FROM FactOnlineSales
--SELECT TOP(10) * FROM DimPromotion

SELECT *
FROM DimCustomer
WHERE CustomerKey IN (
		SELECT CustomerKey
		FROM FactOnlineSales
		WHERE PromotionKey IN (
				SELECT PromotionKey
				FROM DimPromotion
				WHERE PromotionName ='Asian Holiday Promotion')
		)

/* 6. A empresa implementou um programa de fidelização de clientes empresariais. Todos aqueles 
que comprarem mais de 3000 unidades de um mesmo produto receberá descontos em outras 
compras. 
Você deverá descobrir as informações de CustomerKey e CompanyName destes clientes.  */

USE ContosoRetailDW

SELECT TOP
	CustomerKey,
	CompanyName
FROM DimCustomer
WHERE CustomerKey IN (
		SELECT 
		CustomerKey
		FROM FactOnlineSales
		GROUP BY CustomerKey, ProductKey
		HAVING COUNT(*) >= 3000
        )

/*  7. Você deverá criar uma consulta para o setor de vendas que mostre as seguintes colunas da 
tabela DimProduct: 
ProductKey, 
ProductName, 
BrandName, 
UnitPrice 
Média de UnitPrice.   */

SELECT
	ProductKey,
	ProductName,
	BrandName,
	UnitPrice,
		(SELECT ROUND(AVG(UnitPrice),2)
		FROM DimProduct) AS 'Média UnitPrice'	
FROM DimProduct


/* 8. Faça uma consulta para descobrir os seguintes indicadores dos seus produtos: 
Maior quantidade de produtos por marca 
Menor quantidade de produtos por marca 
Média de produtos por marca  */

SELECT * FROM DimProduct


SELECT
	MAX(Qtde) AS 'Máximo',
	MIN(Qtde) AS 'Mínimo',
	AVG(Qtde) AS 'Média'
FROM (
		SELECT
			BrandName,
			COUNT(ProductKey) AS 'Qtde'
		FROM DimProduct
		GROUP BY BrandName
	) AS Tabela

/*  9. Crie uma CTE que seja o agrupamento da tabela DimProduct, armazenando o total de 
produtos por marca. Em seguida, faça um SELECT nesta CTE, descobrindo qual é a quantidade 
máxima de produtos para uma marca. Chame esta CTE de CTE_QtdProdutosPorMarca.   */

WITH CTE_QtdProdutosPorMarca AS(
	SELECT 
		BrandName,
		COUNT(*) AS 'Quantidade'
	FROM DimProduct
	GROUP BY BrandName
)

SELECT AVG(Quantidade) AS 'Média Quantidade'
FROM CTE_QtdProdutosPorMarca;



/* 0. Crie duas CTEs:  
(i) a primeira deve conter as colunas ProductKey, ProductName, ProductSubcategoryKey, 
BrandName e UnitPrice, da tabela DimProduct, mas apenas os produtos da marca Adventure 
Works. Chame essa CTE de CTE_ProdutosAdventureWorks. 
(ii) a segunda deve conter as colunas ProductSubcategoryKey, ProductSubcategoryName, da 
tabela DimProductSubcategory mas apenas para as subcategorias ‘Televisions’ e ‘Monitors’. 
Chame essa CTE de CTE_CategoriaTelevisionsERadio. 
Faça um Join entre essas duas CTEs, e o resultado deve ser uma query contendo todas as colunas 
das duas tabelas. Observe nesse exemplo a diferença entre o LEFT JOIN e o INNER JOIN.  */


WITH CTE_ProdutosAdventureWorks AS(
	SELECT 
		ProductKey,
		ProductName,
		ProductSubcategoryKey,
		BrandName,
		UnitPrice
	FROM DimProduct
	WHERE BrandName = 'Adventure Works'
),

CTE_CategoriaTelevisionsEMonitores AS (
	SELECT
		ProductSubcategoryKey,
		ProductSubcategoryName
	FROM DimProductSubcategory
	WHERE ProductSubcategoryName  IN ('Televisions','Monitors')
)

--SELECT * FROM CTE_ProdutosAdventureWorks  

SELECT 
	CTE_ProdutosAdventureWorks.*,
	CTE_CategoriaTelevisionsEMonitores.ProductSubcategoryName
FROM CTE_ProdutosAdventureWorks
INNER JOIN CTE_CategoriaTelevisionsEMonitores
ON CTE_ProdutosAdventureWorks.ProductSubcategoryKey = CTE_CategoriaTelevisionsEMonitores.ProductSubcategoryKey






