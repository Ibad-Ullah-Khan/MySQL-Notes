/* TASK 4:
   Use Case | Assign Unique IDs to the Rows of the 'Order Archive'
*/

SELECT
ROW_NUMBER() OVER(ORDER BY OrderID ) UniqueID,
*
FROM Sales.OrdersArchive