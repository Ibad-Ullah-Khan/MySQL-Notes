/* TEMPORARY TABLES
	Stores intermediate results in temporary storage within the database
		during the session.
	The database will drop all temporary tables once the session ends.

*/

SELECT *
INTO #orders
FROM Sales.Orders;


-- Retreving data from the temprory table

SELECT * 
FROM #orders;

DELETE FROM #orders
WHERE OrderStatus = 'Delivered';