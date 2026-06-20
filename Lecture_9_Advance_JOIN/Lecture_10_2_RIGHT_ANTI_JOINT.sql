/* RIGHT ANTI JOIN: Returns row from right that has no match in left
		TASK:
			 Get all orders without matching customers
Order of the table is important*/

SELECT*
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id
WHERE c.id IS NULL