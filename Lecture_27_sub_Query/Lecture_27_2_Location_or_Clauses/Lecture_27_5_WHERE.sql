/* Subquery in WHERE:
				used to decide which rows to include or exclude

   Types:

   1: WHERE clause in Comparistion Operator
   Rule:Only sclar subqueries are allowed to be used

   TASK 6:
   Find the products that have a price higher than the average price of all products.
*/

SELECT
	ProductID,
	Price
FROM Sales.Products
WHERE Price > (
			SELECT
				AVG(Price) avgPrice
			FROM Sales.Products
);