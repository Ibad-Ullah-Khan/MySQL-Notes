/* CAST():
		  is a SQL function used to convert a value from 
		  one data type to specified data type.*/

SELECT
CAST('123' AS INT) [String to Int],
CAST(123 AS VARCHAR) [Int to Varchar],
CAST('2025-08-20' AS DATE) [String to Date],
CAST('2025-08-20' AS DATETIME) [String to DateTime],
CreationTime,
CAST(CreationTime AS DATE) [DateTime to Date]
FROM Sales.Orders