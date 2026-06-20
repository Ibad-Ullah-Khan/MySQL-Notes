-- We can update CTAS by first dropping the current one and then creating the next one

IF OBJECT_ID('Sales.MonthlyOrders','U') IS NOT NULL
	DROP TABLE Sales.MonthlyOrders;

GO
SELECT 
	DATENAME(MONTH,OrderDate) OrderMonth,
	COUNT(OrderID) totalOrders
INTO Sales.MonthlyOrders
FROM Sales.Orders
GROUP BY
		DATENAME(MONTH,OrderDate);


/*
GO:
It tells SQL Server:
“Finish this batch of SQL statements here, then start a new one.”

batch = a group of SQL statements sent together for execution