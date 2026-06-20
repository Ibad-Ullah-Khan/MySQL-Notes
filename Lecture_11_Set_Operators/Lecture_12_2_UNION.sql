/* UNION: Returns all district rows from both quries
		  Remove duplicate rows from the results
	TASK:
	      Combine the data from employees and customers into one table.*/

SELECT   -- The order of the quries in union operation does't effect result
FirstName,
LastName
FROM Sales.Customers
UNION
SELECT
FirstName,
LastName
FROM Sales.Employees;
--If FirstName is the same but LastName is different, 
-- both rows will appear in the result.