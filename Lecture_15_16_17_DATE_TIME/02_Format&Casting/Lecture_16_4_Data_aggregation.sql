/* Data aggregation = summarizing detailed data into meaningful 
					  groups.
Examples:
Total sales per year
Total orders per month
Average amount per quarter */

SELECT
FORMAT(OrderDate, 'MMM-yy') Order_date,
COUNT(*) NoOfOrders
FROM Sales.Orders
GROUP BY FORMAT(OrderDate, 'MMM-yy')