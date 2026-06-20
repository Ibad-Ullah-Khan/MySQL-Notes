/* TASK:
		Show CreationTime using the following format:
		Day Wed Jan Q1 2025 12:34:56 PM */

SELECT
OrderID,
CreationTime,
'Day '+FORMAT(CreationTime,'ddd MMM') +
' Q'+ DATENAME(quarter,CreationTime) + 
' ' + FORMAT(CreationTime,'yyyy hh:mm:ss tt')CustomerFormat
FROM Sales.Orders

/* A quarter divides the year into 4 equal parts, each of 3 months:
Quarter		Months
1			January–March
2			April–June
3			July–September
4			October–December