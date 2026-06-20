/* LEFT JOIN: Returns all rows from left and only matching from Right
	TASK:
		Get all customers along with their orders, including without orders*/

SELECT
	C.id,
	C.first_name,
	C.country,
	O.customer_id,
	O.sales
FROM customers AS C -- Here tables order are important
LEFT JOIN orders AS O
ON C.id = O.customer_id