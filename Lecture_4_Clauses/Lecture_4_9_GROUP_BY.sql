-- Find the total score and total number of customers from each country

SELECT
	country,
	SUM(score) AS total_score,
	COUNT(id) AS total_cus
FROM customers
GROUP BY country