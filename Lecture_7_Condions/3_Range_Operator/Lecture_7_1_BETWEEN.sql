/* BETWEEN : Check if a value is within in a range
	TASK:
		Retrieve all customers whose range falls
		betweem 100 and 500. */

SELECT*
FROM customers
WHERE score BETWEEN 100 AND 500