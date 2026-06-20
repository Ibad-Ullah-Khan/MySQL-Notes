/* ROW_NUMBER():
				Assign a unique sequential number to each row

TASK 1:
   Rank Orders Based on Sales from Highest to Lowest
*/

SELECT
OrderID,
ProductID,
Sales,
ROW_NUMBER() OVER(ORDER BY Sales DESC) Ranking
FROM Sales.Orders