/* EOMONTH: 
			Return the last day of the month 
   CAST() :
			is used to convert a value from one data type to another.*/

SELECT
CreationTime,
EOMONTH(CreationTime) AS endOfMonth,
CAST(DATETRUNC(MONTH, CreationTime) AS DATE) AS startOfMonth
FROM Sales.Orders