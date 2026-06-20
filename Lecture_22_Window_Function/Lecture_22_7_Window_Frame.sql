/* Window Frame:
		A window frame defines which rows inside the window should be 
		used for the calculation for the current row.
Simple definition:
		Window frame = the subset of rows from the partition 
		used for the calculation at each row.

Common Window Frame Options

#1️: UNBOUNDED PRECEDING
Start from first row of partition

#2️: CURRENT ROW
Stop at current row

#3️: N PRECEDING
Look N rows before

#4️: N FOLLOWING
Look N rows ahead

TASK 7: 
   Calculate Total Sales by Order Status for current and next two orders 
*/

SELECT
	OrderID,
	OrderDate,
	OrderStatus,
	Sales,
	SUM(Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate
	ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) TotalSales
FROM Sales.Orders;

SELECT 
	OrderID,
	OrderDate,
	OrderStatus,
	Sales,
	SUM(Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate
	ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) TotalSales
FROM Sales.Orders;

-- Defalut Frame
-- ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW