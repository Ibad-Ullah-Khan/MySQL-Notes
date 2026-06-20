-- If you want selected columns from the two then

SELECT
	id,
	first_name,
	country,
	order_id,
	sales
FROM customers
INNER JOIN orders
ON id = customer_id