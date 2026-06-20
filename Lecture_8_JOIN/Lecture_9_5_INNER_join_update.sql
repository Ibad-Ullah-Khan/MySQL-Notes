/* Column Ambiguity:Column ambiguity happens when two or more tables a JOIN have
columns with the same name,and you do not specify which table the column belongs to.
->: Add the table name before the column to avoid 
	confusion in joins with same-named columns */

-- For example it the id name is same for both table

SELECT
	customers.id, -- put table name then dot then column name
	customers.first_name,
	customers.country,
	orders.order_id,
	orders.sales
FROM customers
INNER JOIN orders
ON customers.id = orders.customer_id

-- It will clear the confustion that from which table the column belong