/* IS NULL
Returns TRUE if the value IS NULL, otherwise it returns FALSE.
Syntax: value IS NULL
IS NOT NULL:
Returns TRUE if the value IS NOT NULL, otherwise it returns FALSE.
Syntax: value IS NOT NULL

TASK 5: 
   Identify the customers who have no scores 
*/
SELECT *
FROM Sales.Customers
WHERE Score IS NULL;

/* TASK 6: 
   Identify the customers who have scores 
*/
SELECT *
FROM Sales.Customers
WHERE Score IS NOT NULL;
