/* TASK 8:
   Divide Orders into Groups for Processing
*/

SELECT
NTILE(4) OVER(ORDER BY OrderID ) Buckets,
*
FROM Sales.Orders