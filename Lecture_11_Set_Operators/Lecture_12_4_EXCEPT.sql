/* EXCEPT: Returns all distinct rows from the first query that are not 
		   found in the second query.
It is the only one where the order of queries affects the final result.
It return unique rows in first table that are not in the second table

	TASK:
		Find employees that are not customes at the same time*/

SELECT
FirstName,
LastName
FROM Sales.Employees
EXCEPT
SELECT
FirstName,
LastName
FROM Sales.Customers