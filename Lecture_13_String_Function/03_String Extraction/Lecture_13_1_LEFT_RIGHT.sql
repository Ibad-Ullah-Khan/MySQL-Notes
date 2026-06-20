/* LEFT:
		Extract specific number of characters from the start
   Right:
		Extract specific number of charactr from the end
	TASK:
		Retreive the first two character from all customers*/

SELECT
first_name,
LEFT(TRIM(first_name),2) AS left_name
FROM customers

/* TASK:
		Retreive the last two character from all customers*/

SELECT
first_name,
RIGHT(TRIM(first_name),2) AS right_name
FROM customers