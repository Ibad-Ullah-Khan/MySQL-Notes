/*
Standalone CTE
		Defined and Used independently.
		Runs independently as it's self-contained and doesn't rely on other CTEs 
		or queries.

TASK:
Step1: Find the total Sales Per Customer (Standalone CTE)
*/
SELECT
	CustomerID,
	SUM(Sales) totalScore
FROM Sales.Orders
GROUP BY CustomerID;
-- Using CTE:

WITH CTE_totalSales AS
(
SELECT							-- CTE Query
	CustomerID,
	SUM(Sales) Totalsales
FROM Sales.Orders
GROUP BY
		CustomerID
-- ORDER BY
		--CustomerID       -> Order by is not allowed here
)
-- Main Query
SELECT
	c.CustomerID,
	c.FirstName,
	c.LastName,
	cts.Totalsales
FROM Sales.Customers c
LEFT JOIN CTE_totalSales cts
ON cts.CustomerID = c.CustomerID;

/* RULE:
		You cannot use ORDER BY directly within the CTE */