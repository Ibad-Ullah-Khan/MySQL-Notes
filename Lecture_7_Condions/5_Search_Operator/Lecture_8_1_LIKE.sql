/* LIKE: Search for a pattern in text
	TASK:
		Find all customers whose name start with M */

SELECT*
FROM customers
WHERE first_name LIKE 'M%'