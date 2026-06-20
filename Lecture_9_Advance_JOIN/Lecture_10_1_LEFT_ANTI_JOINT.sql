/* LEFT ANTI JOIN: Returns row from left that has no match in Right
			TASK:
				Get all customers who heave't placed any order
The order of table is important */

SELECT*
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NULL
