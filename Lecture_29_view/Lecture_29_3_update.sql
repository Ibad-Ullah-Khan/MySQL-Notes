-- Updating the View
/*
CREATE OR REPLACE VIEW Sales.v_month_summry AS 
(
	SELECT 
		DATETRUNC(MONTH,OrderDate) OrderMonth,
		SUM(Sales) totalSales,
		SUM(Quantity) totalQuantity
	FROM Sales.Orders
	GROUP BY
			DATETRUNC(MONTH,OrderDate)
)
WE don't have this syntax here so we can it by 2nd method
*/

-- first drop the current one
DROP VIEW Sales.v_month_summry;
-- Then create the update one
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