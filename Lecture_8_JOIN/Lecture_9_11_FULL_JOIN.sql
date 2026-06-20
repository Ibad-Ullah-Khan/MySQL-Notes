/* FULL JOIN: Returns all rows from both tables
	TASK:
		Get all customers and all orders even if thers's no match
Order is not important here */

SELECT
	C.id,
	C.first_name,
	C.country,
	O.customer_id,
	O.order_id,
	O.sales
FROM orders AS O
FULL JOIN customers AS C
ON C.id = O.customer_id