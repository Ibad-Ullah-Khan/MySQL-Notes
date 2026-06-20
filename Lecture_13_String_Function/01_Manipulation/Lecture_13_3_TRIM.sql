/* TRIM:
		removes extra spaces from the beginning and end of a text value.
	TASK:
		Find customers whose first_name contain leading or traling space*/

SELECT
first_name
FROM customers
WHERE first_name != TRIM(first_name)

-- Second method

SELECT
first_name,
LEN(first_name) len_name,
LEN(TRIM(first_name)) len_trim_name,
LEN(first_name) - LEN(TRIM(first_name)) AS Flag
FROM customers
WHERE LEN(first_name) != LEN(TRIM(first_name))
