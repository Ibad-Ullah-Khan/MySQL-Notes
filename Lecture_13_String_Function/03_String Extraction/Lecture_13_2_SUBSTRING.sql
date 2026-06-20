/* SUBSTRING:
			Extracts a part of string at a specified position
	TASK:
		Retrieve a list of customers first_names removing the
		first character
	Syntax:
		SUBSTRING(string_expression, start_position, length)
*/

SELECT
first_name,
SUBSTRING(first_name,2,len(first_name)) AS Sub_name
FROM customers