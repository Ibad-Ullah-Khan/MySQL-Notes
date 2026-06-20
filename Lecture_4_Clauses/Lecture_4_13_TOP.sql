-- Retrieve 3 customers with heighest score

SELECT TOP 3 *
FROM customers
ORDER BY score DESC