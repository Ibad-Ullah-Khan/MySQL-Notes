/* UNION ALL :
		Return all rows from both quries, including duplicates
-- UNION ALL is generally faster then UNION
Use:
	If you are confident that there is no duplicate then use UNION ALL
	Use Union All to find duplicates and qulity issue

	TASK:
		Combine the data from employees and customers into one 
		table including duplicate.*/

SELECT
FirstName,
LastName
FROM Sales.Customers
UNION ALL
SELECT
FirstName,
LastName
FROM Sales.Employees