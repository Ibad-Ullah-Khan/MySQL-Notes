/* TASK 7:
   Segment all Orders into 3 Categories: High, Medium, and Low Sales.
*/
SELECT*,
CASE WHEN Buckets = 1 THEN 'High'
	 WHEN Buckets = 2 THEN 'Medium'
	 WHEN Buckets = 3 THEN 'Low'
END SalesSegmentation
FROM (
	SELECT
	OrderID,
	Sales,
	NTILE(3) OVER (ORDER BY Sales DESC) Buckets
	FROM Sales.Orders
)t