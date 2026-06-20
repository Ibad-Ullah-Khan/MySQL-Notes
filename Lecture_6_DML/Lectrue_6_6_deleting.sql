-- Delete all customers with id greate then 5

DELETE FROM customers
WHERE id > 5

SELECT* FROM customers

-- Always use WHERE to avoid deleting all rows unintentially
-- Without WHERE, all rows will be deleted