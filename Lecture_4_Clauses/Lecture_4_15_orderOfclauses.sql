
SELECT * FROM Sales.Customers;

SELECT DISTINCT TOP 1
    AVG(Score) avgScore
FROM Sales.Customers
WHERE Score > 400
GROUP BY
    Score
HAVING AVG(Score) > 500
ORDER BY AVG(Score) DESC;