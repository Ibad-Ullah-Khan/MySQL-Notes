/* INTERSECT: 
			Return the rows that common in both quries
			Return common rows between tables
	TASK
		Find employees that are also customers*/

SELECT
FirstName,
LastName
FROM Sales.Customers
INTERSECT
SELECT
FirstName,
LastName
FROM Sales.Employees