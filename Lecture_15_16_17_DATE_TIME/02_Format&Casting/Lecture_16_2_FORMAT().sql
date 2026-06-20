/* FORMAT():
			is used to change the way a value (number, date, or time) 
			is displayed in SQL.
It does not change the actual data, just how it looks in the query result.
*/

SELECT
OrderID,
CreationTime,
FORMAT(CreationTime,'MM-dd-yyyy') USA_Format,
FORMAT(CreationTime,'dd-MM-yyyy') Euro_Format,
FORMAT(CreationTime,'yyyy-MM-dd') Stand_Format,
FORMAT(CreationTime,'dd') dd,
FORMAT(CreationTime,'ddd') ddd,
FORMAT(CreationTime,'dddd') dddd,
FORMAT(CreationTime,'MM') MM,
FORMAT(CreationTime,'MMM') MMM,
FORMAT(CreationTime,'MMMM') MMMM
FROM Sales.Orders