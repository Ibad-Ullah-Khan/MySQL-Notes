/* Change the score of customer 8 to 0
	and update the country to uk*/

UPDATE customers
SET score = 0,
	country = 'UK'
WHERE id = 8

SELECT* FROM customers