/* LEN:
		Count characters
	TASK:
		Calculate lenght of first_name of each customer*/
SELECT
first_name,
LEN(first_name) AS length_name
FROM customers