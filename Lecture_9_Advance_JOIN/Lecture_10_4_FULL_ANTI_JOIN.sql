/* FULL ANTI TABLE: Returns only rows that don't match in either table
		TASK:
			Find customers without orders and
			orders without customers
order of the table does't matter*/

SELECT*
FROM customers AS c
FULL JOIN orders AS o
ON c.id = o.customer_id
WHERE
	c.id IS NULL
	OR
	o.customer_id IS NULL
	