-- Find the total number of customers

SELECT
COUNT(*) AS Total_no_orders,
SUM(Sales) AS Total_sales,
AVG(Sales) AS AvgSales,
MAX(Sales) AS HighSales,
MIN(Sales) AS LowestSales
FROM Sales.Orders

-- Find the total sales of all orders

