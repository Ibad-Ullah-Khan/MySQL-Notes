/* CASE Statment:
				Evaluates a list of conditions and return a value
				when the first condition is met

   Syntax:
   
   CASE
		WHEN condition1 THEN result1
		WHEN condition2 THEN result2
		...
		ELSE result3
   END 
Purpose:
		#1:Data Transformation
			Drive new information
			Create new columns based on existing columns
		#2:Categorizing Data
			Group the data into different catagories
			base on certain conditions
TASK:
	Generate a report showing the total sales for each category:
	High: If the sales higher than 50
	Medium: If the sales between 20 and 50
	Low: If the sales equal or lower than 20
	Sort the result from lowest to highest.*/
SELECT
Catogray,
SUM(Sales) AS TotalSales
FROM(
	SELECT
	OrderID,
	Sales,
	CASE
		WHEN Sales > 50 THEN 'High'
		WHEN Sales > 20 THEN 'Medium'
		ELSE 'Low'
	END Catogray
	FROM Sales.Orders
)t -- is temprory name for the sub query
GROUP BY Catogray
ORDER BY TotalSales DESC

-- You can use the case statement everywhere,
-- The datatype must be same for each condition