-- We will get the same resutl as previous file through alternative way
SELECT*
FROM orders AS o
LEFT JOIN customers AS c
ON o.customer_id = c.id
WHERE c.id IS NULL