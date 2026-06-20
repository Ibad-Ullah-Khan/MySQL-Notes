/* JOIN Subquery:
				A join subquery is when you treat a subquery like a table and join 
                it with another table using INNER JOIN, LEFT JOIN, etc.
                Subquery can aggregate, filter, or transform data
                Outer query joins it with real tables

 TASK 4:
   Show all customer details and the total orders of each customer.
*/

SELECT
    c.*,
    o.TotalOrders
FROM Sales.Customers AS c
LEFT JOIN (
    -- Subquery
    SELECT
        CustomerID,
        COUNT(*) AS TotalOrders
    FROM Sales.Orders
    GROUP BY CustomerID
) AS o
    ON c.CustomerID = o.CustomerID;

SELECT * FROM Sales.Customers;
SELECT * FROM Sales.Orders;
