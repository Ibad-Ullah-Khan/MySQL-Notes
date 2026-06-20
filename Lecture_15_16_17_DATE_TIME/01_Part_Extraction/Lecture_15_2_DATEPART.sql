/* DATEPART:
			Return a specefic part of the date as a number 
			Output will be int*/
--For years
SELECT
CreationTime,
DATEPART(YEAR, CreationTime) AS date_part
FROM Sales.Orders

-- For months
SELECT
CreationTime,
DATEPART(MONTH, CreationTime) AS date_part
FROM Sales.Orders

-- For Day
SELECT
CreationTime,
DATEPART(DAY, CreationTime) AS date_part
FROM Sales.Orders

-- AS Whole

SELECT
CreationTime,
DATEPART(YEAR,CreationTime) AS year_part,
DATEPART(MONTH,CreationTime) AS month_part,
DATEPART(DAY, CreationTime) AS day_part,
DATEPART(HOUR, CreationTime) AS hour_part,
DATEPART(MINUTE, CreationTime) AS mini_part,
DATEPART(SECOND, CreationTime) AS second_part,
DATEPART(QUARTER, CreationTime) AS Quater_part,
DATEPART(WEEK, CreationTime) AS Week_part
FROM Sales.Orders