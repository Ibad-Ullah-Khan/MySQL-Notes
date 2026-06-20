/* DATETRUNC():
		truncates a date or datetime to a specified unit, like year, 
		month, day, quarter, etc.
It basically removes smaller parts of the date
It will reset the time to zero and the date to 01.*/

SELECT
CreationTime,
DATETRUNC(MINUTE, CreationTime) AS upto_min,
DATETRUNC(MONTH, CreationTime) AS upto_month
FROM Sales.Orders