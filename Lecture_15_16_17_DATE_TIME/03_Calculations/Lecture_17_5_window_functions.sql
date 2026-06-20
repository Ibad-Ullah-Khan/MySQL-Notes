/* LAG():
		Access value from previous row
   OVER():
		OVER() tells SQL which rows should be used to calculate the result.
Find the number of days between each year and previous year */

SELECT
OrderID,
OrderDate CurrentOrderDate,
LAG(OrderDate) OVER (ORDER BY OrderDate) previousOrderDate,
DATEDIFF(day,LAG(OrderDate) OVER (ORDER BY OrderDate),OrderDate) 
FROM Sales.Orders