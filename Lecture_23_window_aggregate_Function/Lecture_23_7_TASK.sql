/* TASK:
   Find all orders where Sales are higher then average Sales across all orders
*/
SELECT
*
FROM(
	SELECT
		OrderID,
		ProductID,
		Sales,
		AVG(Sales) OVER() AvgSales
	FROM Sales.Orders
)t
WHERE Sales > AvgSales
