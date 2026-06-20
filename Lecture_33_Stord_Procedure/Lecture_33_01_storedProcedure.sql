/*Stored Procedure:
	A stored procedure is a pre-written SQL program stored in the database
	that you can execute whenever needed.
*/
-- Step 1: Write a Query
-- For USA Customers Find the Total Number of Customers and the Average Score

SELECT
	COUNT(*) totalCustomer,
	AVG(Score) avgScore
FROM Sales.Customers
WHERE Country = 'USA';

-- Step2: Turning Query into Stored procedure

CREATE PROCEDURE getSummeryCustomer AS 
BEGIN
SELECT
	COUNT(*) totalCustomer,
	AVG(Score) avgScore
FROM Sales.Customers
WHERE Country = 'USA'
END

-- Step3: Execute the stored procedure

EXEC getSummeryCustomer;