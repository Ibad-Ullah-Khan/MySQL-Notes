-- Instead of writing table name infront of each column we accept at though AS.

SELECT
	C.id,
	C.first_name,
	C.country,
	O.order_id,
	O.sales
FROM customers AS C
INNER JOIN orders AS O
ON C.id = O.customer_id