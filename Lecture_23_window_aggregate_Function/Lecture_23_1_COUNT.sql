/* Window Aggregate Functions
   These functions allow you to perform aggregate calculations over a set 
   of rows without the need for complex subqueries. They enable you to compute 
   counts, sums, averages, minimums, and maximums while still retaining access 
   to individual row details.

Count():
		Retruns the number of rows within a window
-> Counts all the rows in a table, regardless of whether any value is Null
-> Counts all the rows, regardless of their datatype
Count(column):
		counts the numbers of non null values
TASK 1:
   Find the Total Number of Orders and the Total Number of Orders for Each Customer
*/

SELECT
	OrderID,
	CustomerID,
	COUNT(OrderID) OVER() totalOrders,
	COUNT(CustomerID) OVER(PARTITION BY CustomerID) TotalCustomer
FROM Sales.Orders

--Find total number of customer also
SELECT
    OrderID,
    CustomerID,
    (SELECT COUNT(DISTINCT CustomerID)
     FROM Sales.Orders) AS TotalCustomers
FROM Sales.Orders;