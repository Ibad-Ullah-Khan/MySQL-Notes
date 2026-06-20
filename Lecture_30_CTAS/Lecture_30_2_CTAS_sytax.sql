SELECT 
	DATENAME(MONTH,OrderDate) OrderMonth,
	COUNT(OrderID) totalOrders
INTO Sales.MonthlyOrders
FROM Sales.Orders
GROUP BY
		DATENAME(MONTH,OrderDate);

SELECT * FROM Sales.MonthlyOrders;