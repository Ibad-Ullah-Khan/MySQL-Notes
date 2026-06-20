/* VIEW:
		Virtual table created from a query.
		Virtual table based on the result set of a query without storing the data
		in the database.
		view: saved query, you can you it like a table 
If a table or view is created  without specifing a schema, it defalut to the DBO
*/

-- Find the running total of sales for each month

WITH CTE_monthly_summery AS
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

SELECT
	OrderMonth,
	totalSales,
	SUM(totalSales) OVER(ORDER BY OrderMonth) AS Runningtotal
FROM CTE_monthly_summery;


-- Now creating view for it

CREATE VIEW v_month_summry AS 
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

SELECT * FROM dbo.v_month_summry;

SELECT
	OrderMonth,
	totalSales,
	SUM(totalSales) OVER(ORDER BY OrderMonth) AS Runningtotal
FROM v_month_summry;
