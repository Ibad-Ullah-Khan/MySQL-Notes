/* Parameters are input (or output) values that you pass
	to a stored procedure to make it dynamic and reusable.*/

-- For Germany Customers Find the Total Number of Customers and the Average Score

CREATE PROCEDURE getSummeryGermany @Country NVARCHAR(50) AS
BEGIN
SELECT
	COUNT(*) totalCustomer,
	AVG(Score) avgScore,
	@Country AS country
FROM Sales.Customers
WHERE Country = @Country
END;
--Error: This will not work becuse it is present
-- Now let's update it

ALTER PROCEDURE getSummeryGermany @Country NVARCHAR(50) AS
BEGIN
SELECT
	COUNT(*) totalCustomer,
	AVG(Score) avgScore,
	@Country AS country
FROM Sales.Customers
WHERE Country = @Country
END;

EXEC getSummeryGermany @Country = 'Germany';
EXEC getSummeryGermany @Country = 'USA';

-- DROP Stored Procedure

DROP PROCEDURE getSummeryGermany;

-- Dynamic parameter

CREATE PROCEDURE getSummeryGermany @Country NVARCHAR(50) = 'USA'
AS
BEGIN
SELECT
	COUNT(*) totalCustomer,
	AVG(Score) avgScore,
	@Country AS country
FROM Sales.Customers
WHERE Country = @Country
END;

EXEC getSummeryGermany;