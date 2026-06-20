/* ANY Operator:
            Checks if a value matches All value in the list
TASK 9:
   Find female employees whose salaries are greater than the salaries 
   of all male employees.
*/
SELECT
    EmployeeID, 
    FirstName,
    Salary
FROM Sales.Employees
WHERE Gender = 'F'
  AND Salary > ALL (
      SELECT Salary
      FROM Sales.Employees
      WHERE Gender = 'M');