/* NOT: (Reverse) Excludes matching values
	TASK:
		Retrieve all customers without USA */

SELECT*
FROM customers
WHERE NOT country = 'USA'