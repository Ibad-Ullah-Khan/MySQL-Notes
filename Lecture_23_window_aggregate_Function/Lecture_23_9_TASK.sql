-- Show the employees have the heighest salaries

SELECT
*
FROM(
	SELECT
		EmployeeID,
		FirstName,
		Salary,
		MAX(Salary) OVER() HighestSalary
	FROM Sales.Employees
)t
WHERE Salary = HighestSalary