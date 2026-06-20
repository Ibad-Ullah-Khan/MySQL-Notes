
IF OBJECT_ID('Sales.v_month_summry') IS NOT NULL
	DROP VIEW Sales.v_month_summry;
GO

CREATE VIEW Sales.v_month_summry AS 
(
	SELECT 
		DATETRUNC(MONTH,OrderDate) OrderMonth,
		SUM(Sales) totalSales,
		COUNT(OrderID) totalorders,
		SUM(Quantity) totalQuantity
	FROM Sales.Orders
	GROUP BY
			DATETRUNC(MONTH,OrderDate)
)