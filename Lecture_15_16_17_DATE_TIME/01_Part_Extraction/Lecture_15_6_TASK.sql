/* TASK:
		How many orders were placed each year */

SELECT
YEAR(OrderDATE),
COUNT(*) NoOfOrders
FROM Sales.Orders
GROUP BY YEAR(OrderDate)

/* TASK:
		How many orders were placed each months */
SELECT
DATENAME(MONTH, OrderDate) AS OrderMonth,
COUNT(*) NoOfOrders
FROM Sales.Orders
GROUP BY DATENAME(MONTH,orderDate)