/* OR: At least one condition must be true.
	TASK:
		Retrieve all customers who are either from USA
		OR score greater then 500
	*/

SELECT*
FROM customers
WHERE country = 'USA' OR score > 500