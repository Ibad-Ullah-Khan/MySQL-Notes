-- Alternative way, Result will be same like the past file

SELECT
	C.id,
	C.first_name,
	C.country,
	O.customer_id,
	O.order_id,
	O.sales
FROM orders AS O -- Here tables order are important
LEFT JOIN customers AS C
ON C.id = O.customer_id