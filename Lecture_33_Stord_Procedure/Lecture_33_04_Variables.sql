/*
A variable is a temporary value holder used inside a stored procedure
	to store and manipulate data during execution. */

-- Total Customer from Germany: 2
-- Total Score from Germany: 425


ALTER PROCEDURE getSummeryGermany @Country NVARCHAR(50) = 'USA'
AS
BEGIN
DECLARE @totalCustomer INT , @avgScore FLOAT;
SELECT
	@totalCustomer = COUNT(*),
	@avgScore = AVG(Score)
FROM Sales.Customers
WHERE Country = @Country;

PRINT 'Total Customer from '+ @Country +':' + CAST(@totalCustomer AS NVARCHAR);
PRINT 'Total Score from ' + @Country + ':' +  CAST(@avgScore AS NVARCHAR);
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