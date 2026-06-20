/* TASK:
		Find the average scores of customers and treat Nulls as 0
		And additional provide details such CustomerID & LastName
		*/

SELECT
CustomerID,
LastName,
Score,
CASE
	WHEN Score IS NULL THEN 0
	ELSE Score
END ScoreClean,
AVG(CASE
	WHEN Score IS NULL THEN 0
	ELSE Score
END) OVER() CleanAvgscore,
AVG(Score) OVER() AvgScore
FROM Sales.Customers