/* DENSE_RANK() :
	assigns ranks without skipping numbers, even when there are ties.
	Same values → same rank 
	No gaps in ranking

TASK 1:
   Rank Orders Based on Sales from Highest to Lowest
*/

SELECT
	OrderID,
	ProductID,
	Sales,
	DENSE_RANK() OVER(ORDER BY Sales DESC)
FROM Sales.Orders