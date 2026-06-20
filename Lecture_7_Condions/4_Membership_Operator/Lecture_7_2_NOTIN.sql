/* NOT IN: Checks if a NOT value exist in a list
 TASK:
	Retrieve all customers not from Germany
	not from USA*/

SELECT*
FROM customers
WHERE country NOT IN('Germany', 'USA')