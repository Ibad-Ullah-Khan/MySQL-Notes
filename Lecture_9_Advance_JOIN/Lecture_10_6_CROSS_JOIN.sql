/* CROSS JOIN: Combines every row from left with every row from right
			   All combination (Cartersian Join)
		TAS:
			Generate all possible combination of customers with orders
Order does't matter */

SELECT*
FROM customers
CROSS JOIN orders