/* FROM Sub Query:
				Used as a temporary table for the main query

   Syntax:
			SELECT column1, column2, ...
			FROM (
			SELECT column FROM table1 WHERE condition
			) AS alias

	=> When you use a subquery in the FROM clause (often called a Derived Table), 
	most SQL databases require you to give it a name (alias) so the outer query 
	knows how to refer to it.
	*/

	/* TASK 1:
   Find the products that have a price higher than the average price of all products.
	*/

	-- Main Query
SELECT
*
FROM (
    -- Subquery
    SELECT
        ProductID,
        Price,
        AVG(Price) OVER () AS AvgPrice
    FROM Sales.Products
) AS t
WHERE Price > AvgPrice;


/* Key Rule
Any column you reference in outer query must exist in the subquery result 


Why Use * in the Outer Query?
* = select all columns returned by the subquery
It doesn’t mean it fetches columns from the original table
It only fetches columns returned by the subquery
*/
