/* SELECT Sub Query:
				Used to aggregate data side by side with the main query's data, 
				allowing for direct comparsion

   Syntax:
			SELECT
    		Column1,
    		( SELECT column FROM table1 WHERE condition ) AS alias
		FROM table1

   Rules:
		Only Scalar Subqueries are allowed to be used */


/* TASK 3:
   Show the product IDs, product names, prices, and the total number of orders.
*/
SELECT
	ProductID,
	Product,
	Category,
	(
	SELECT
		COUNT(*)
	FROM Sales.Orders
	) AS totalOrders
	FROM Sales.Products;