-- TASK:

SELECT
	orderDate,
	ISDATE(orderDate)
FROM
(
	SELECT  '2025-08-20' AS orderDate UNION
	SELECT '2026-08-20' UNION
	SELECT '2024-4-15' UNION
	SELECT '2025-8'
	)t

/* t is a table alles
A table alias is a temporary name you give to a table or subquery in SQL.
It lets SQL refer to the result of a subquery as a table.
Without it, SQL will give an error in the FROM clause.*/