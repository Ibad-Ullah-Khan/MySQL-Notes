-- Find highest Sales for each Product

SELECT*
FROM (
SELECT
	OrderID,
	ProductID,
	Sales,
	ROW_NUMBER() OVER(PARTITION BY ProductID ORDER BY Sales DESC) SalesByProd
FROM Sales.Orders
)t 
WHERE SalesByProd = 1