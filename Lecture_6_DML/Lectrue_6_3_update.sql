-- Change the customer 6 score to 0

UPDATE customers
SET score = 98
WHERE id = 6

SELECT* FROM customers

-- Always use WHERE to avoid updating all rows unintentially
-- Without WHERE, all rows will be deleted