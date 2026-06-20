/* Mapping:
			Transform the values from one form to another

   TASK:
		Retreive employees details with gender displayed as
		full text */

SELECT
EmployeeID,
FirstName,
LastName,
Gender,
CASE
	WHEN Gender = 'M' THEN 'Male'
	WHEN Gender = 'F' THEN 'Female'
	ELSE 'Others'
END full_Gender
FROM Sales.Employees