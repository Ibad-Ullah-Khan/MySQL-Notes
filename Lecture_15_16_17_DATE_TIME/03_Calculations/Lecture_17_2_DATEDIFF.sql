/* DATEDIFF():
		Find the difference between two dates */

SELECT
OrderID,
OrderDate,
DATEDIFF(day,OrderDate,ShipDate) AS day_reach
FROM Sales.Orders