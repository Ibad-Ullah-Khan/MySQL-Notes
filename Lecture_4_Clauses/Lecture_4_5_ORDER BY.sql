/* ORDER BY is used to sort the result of a query.
It can sort:
Alphabetically (text)
Numerically
By date
Ascending or Descending

Retrieve all customers and sort the results by the highest scorelist*/

SELECT*
FROM customers 
ORDER BY score DESC