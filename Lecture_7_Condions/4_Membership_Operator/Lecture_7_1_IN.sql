/* IN: Checks if a value exist in a list
 TASK:
	Retrieve all customers either from Germany
	or USA*/

SELECT*
FROM customers
WHERE country IN('Germany', 'USA')