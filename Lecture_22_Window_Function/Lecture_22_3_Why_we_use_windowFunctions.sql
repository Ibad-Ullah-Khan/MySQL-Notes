/* OVER(): 
		The OVER() clause in SQL is used with window functions. It tells 
		SQL which rows should be included in the calculation window 
		for each row.
Simple definition:
		OVER() defines the window (set of rows) over which a function 
		like AVG, SUM, ROW_NUMBER, etc. performs its calculation.

TASK 4: 
   Find the total sales across all orders and for each product,
   additionally providing details such as OrderID and OrderDate 
*/

SELECT
	OrderID,
	OrderDate,
	ProductID,
	SUM(Sales) OVER(PARTITION BY ProductID) TotalSalesByProduct
FROM Sales.Orders

/* PARTITION BY:
		Partition BY splits the data into groups, and the window function
		performs calculations within each group separately.