/* CONCAT: 
			Combine multiple string into one
	TASK:
		Concatinate first name and country into one column */

SELECT
first_name,
country,
CONCAT(first_name,' ',country) AS name_cuntry
FROM customers