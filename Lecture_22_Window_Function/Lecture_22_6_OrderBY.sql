/* ORDER BY inside OVER():
		Sort the data within a window
	It tells SQL:
			 Process rows in this specific order when 
			 performing the window calculation

TASK 6: 
   Rank each order by Sales from highest to lowest */

SELECT
OrderID,
OrderDate,
Sales,
RANK() OVER (ORDER BY Sales DESC) RankSales
FROM Sales.Orders

/*
RANK() assigns a rank to rows based on the order of values, 
where rows with the same value receive the same rank, and the 
next rank skips numbers.
*/