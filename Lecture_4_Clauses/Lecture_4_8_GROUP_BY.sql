/* Group by:
			Combines rows with the same value,
			Aggregates a column by another column*/
-- Find each score for your country:

SELECT
	country,
	SUM(score) AS total_score
FROM customers
GROUP BY country

/* GROUP BY Rule:
			All columns in select must be included in Group By
   GROUP BY LIMITS
			Can't do aggregations and provide details at same time */