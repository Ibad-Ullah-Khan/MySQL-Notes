/* DATEADD:
		Adds or Subtracts specific time intervel to/from a date 
   Syntax:
		DATEADD(datepart, number, date)
*/

SELECT
OrderID,
OrderDate,
DATEADD(day,-10,OrderDate) AS TenDaysBefore,
DATEADD(year,2,OrderDate) AS TwoYearsLater,
DATEADD(month,3,OrderDate) AS ThreeMonthsLater
FROM Sales.Orders