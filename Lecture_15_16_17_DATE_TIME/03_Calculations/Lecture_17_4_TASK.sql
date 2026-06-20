-- Find the average shipping duration in days for each month

SELECT
MONTH(OrderDate) OrderDate,
AVG(DATEDIFF(day,OrderDate,ShipDate)) avgShip
FROM Sales.Orders
GROUP BY MONTH(OrderDate)
