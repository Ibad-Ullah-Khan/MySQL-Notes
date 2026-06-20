-- Order of tables does't matter. You will get the same result at the end

SELECT
	C.id,
	C.first_name,
	C.country,
	O.order_id,
	O.sales
FROM orders AS O
INNER JOIN customers AS C
ON C.id = O.customer_id