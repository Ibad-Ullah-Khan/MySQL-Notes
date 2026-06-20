/* RANK():
	assigns a rank to rows based on ordering, but:
	Same values → same rank
	Next rank is skipped (this is key!)

TASK 1:
   Rank Orders Based on Sales from Highest to Lowest
*/

SELECT
OrderID,
ProductID,
Sales,
RANK() OVER(ORDER BY Sales DESC) Rank_Sales
FROM Sales.Orders