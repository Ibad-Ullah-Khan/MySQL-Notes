/* ANY Operator:
			Checks if a value matches any value in the list
Used to check if a value is true for At least one of the values in a list


TASK 9:
   Find female employees whose salaries are greater than the salaries 
   of any male employees.
*/

SELECT
    EmployeeID, 
    FirstName,
    Salary
FROM Sales.Employees
WHERE Gender = 'F'
  AND Salary > ANY (
      SELECT Salary
      FROM Sales.Employees
      WHERE Gender = 'M'
  );