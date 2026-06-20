/* AND: It returns results only when all specified conditions are TRUE.
 TASK:
	Retrieve all customers who are from USA and have a score
	greater then 500.*/

SELECT*
FROM customers
WHERE country = 'USA' AND score > 500