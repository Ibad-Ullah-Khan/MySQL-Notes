-- Find the total no of orders and  total Sales

SELECT
COUNT(OrderID) TotalOrders,
SUM(Sales) TotalSales
FROM Sales.Orders o
JOIN Sales.Customers c
ON c.CustomerID = o.CustomerID
WHERE c.Country = 'USA'

-- Using multiple queries inside stored procedure
ALTER PROCEDURE getSummeryGermany @Country NVARCHAR(50) = 'USA'
AS
BEGIN
SELECT
	COUNT(*) totalCustomer,
	AVG(Score) avgScore,
	@Country AS country
FROM Sales.Customers
WHERE Country = @Country;

SELECT
COUNT(OrderID) TotalOrders,
SUM(Sales) TotalSales
FROM Sales.Orders o
JOIN Sales.Customers c
ON c.CustomerID = o.CustomerID
WHERE c.Country = 'USA'
END;

EXEC getSummeryGermany;
EXEC getSummeryGermany @Country = 'Germany';
