/* DATENAME:
			Returns the name of the specific part of the date
			Output will be string*/

SELECT
CreationTime,
DATENAME(MONTH, CreationTime) AS month_name,
DATENAME(WEEKDAY, CreationTime) AS day_name,
DATENAME(DAY, CreationTIme) AS day 
FROM Sales.Orders
/* Return numbers value b/c day has no name in month but still they 
are string */