
SELECT
OrderID,
OrderDate,
ShipDate,
CreationTime
FROM Sales.Orders

/* We have three different sources in order to query the date
#1:DATE column from a table: */
SELECT
CreationTime
FROM Sales.Orders

/* #2: Hard coded constant string values */
SELECT
CreationTime,
'2026-03-9' Hadcode
FROM Sales.Orders

/* # GETDATE FUNCTION:
    GETDATE ( ):
				Returns the current date and time at the moment 
				when the query is executed.*/

SELECT
CreationTime,
GETDATE() Today_date
FROM Sales.Orders