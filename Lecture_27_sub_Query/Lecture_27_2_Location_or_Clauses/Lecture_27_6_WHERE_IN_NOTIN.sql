/* IN Operator:
			Checks whether a value matches any value from the list 

   
TASK 7:
   Show the details of orders made by customers in Germany.
*/

SELECT
*
FROM Sales.Orders
WHERE CustomerID IN(
				SELECT
					CustomerID
				FROM Sales.Customers
				WHERE Country = 'Germany'
				);

/*   
TASK 7:
   Show the details of orders made by customers not from Germany.
*/

SELECT
*
FROM Sales.Orders
WHERE CustomerID NOT IN(
				SELECT
					CustomerID
				FROM Sales.Customers
				WHERE Country = 'Germany'
				);


