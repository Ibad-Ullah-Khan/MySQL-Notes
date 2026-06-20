/* CONVERT()?
->CONVERT() is a function that changes a value from one 
data type to another — very similar to CAST().
->Difference: CONVERT() allows an optional style 
parameter for date and number formatting (useful for display).

Sytanx: 
		CONVERT(data_type, expression, style) 
| Style | Format              | Example             |
| ----- | ------------------- | ------------------- |
| 101   | MM/DD/YYYY          | 04/12/2026          |
| 103   | DD/MM/YYYY          | 12/04/2026          |
| 120   | YYYY-MM-DD HH:MI:SS | 2026-04-12 10:30:00 |
*/

SELECT
CONVERT(INT,'123') [String_to_int],
CONVERT(DATE,'2026-03-10') [String_to_Date],
CreationTime,
CONVERT(DATE, CreationTime) [Datetime to Date Convert],
CONVERT(VARCHAR, CreationTime,32) [USA Std. Style:32],
CONVERT(VARCHAR, CreationTime,34) [EURO Std. Style:34]
FROM Sales.Orders