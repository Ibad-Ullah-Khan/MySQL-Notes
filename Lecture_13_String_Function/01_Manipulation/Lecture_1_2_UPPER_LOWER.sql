/* UPPER:
		Convert all lowercase character into upper case
   LOWER:
		Convert all uppercase character into lowercase
   TASK:
		Convert first_name into lowercase */

SELECT
first_name,
country,
LOWER(first_name) AS lower_name
FROM customers

/*  TASK:
		Convert first_name into uppercase */

SELECT
first_name,
country,
UPPER(first_name) AS upper_name
FROM customers

-- You can select all

SELECT*,
UPPER(first_name) AS upper_name
FROM customers