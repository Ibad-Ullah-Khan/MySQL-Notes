 /* GETDATE:
			Use to get the current date
 TASK:
	Calculate the age of employees*/

SELECT
EmployeeID,
BirthDate,
DATEDIFF(year,BirthDate,GETDATE()) Age
FROM Sales.Employees