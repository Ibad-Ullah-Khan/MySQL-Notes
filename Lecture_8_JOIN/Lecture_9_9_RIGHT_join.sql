/* RIGHT JOIN: Returns all rows from Right and only matching from left
	TASK:
		Get all customers along with their orders, including without
		matching customers */

SELECT
	C.id,
	C.first_name,
	C.country,
	O.customer_id,
	O.order_id,
	O.sales
FROM customers AS C -- Here tables order are important
RIGHT JOIN orders AS O
ON C.id = O.customer_id