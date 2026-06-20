/* Updating all customers with a Null score
	by setting their score to 0 */

UPDATE customers
SET score = 0
WHERE score is NULL

SELECT* FROM customers