/* NULLIF ( )
	Compares two expressions returns:
	NULL, if they are equal.
	First Value, if they are not equal.
Syntax:
		NULLIF(value1, value2)
Use Case: NULLIF - DIVISION BY ZERO

TASK 4: 
   Find the sales price for each order by dividing sales by quantity.
   Uses NULLIF to avoid division by zero.
*/
SELECT
    OrderID,
    Sales,
    Quantity,
    Sales / NULLIF(Quantity, 0) AS Price
FROM Sales.Orders;

SELECT * FROM Sales.Orders;