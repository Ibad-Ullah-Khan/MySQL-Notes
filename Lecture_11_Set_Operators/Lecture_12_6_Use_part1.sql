/* Use of set operation:
#1: Combine Information:
	Combine similar information before analyzing the data

	TASK:
		Orders are stored in separate tables (Orders and OrdersArchive).
        Combine all orders into one report without duplicates. */

SELECT*
FROM Sales.Orders
UNION
SELECT*
FROM Sales.OrdersArchive

-- It is a dirty way, In next file
-- Good way

SELECT 
'Orders' AS SourceTable
,[OrderID]
,[ProductID]
,[CustomerID]
,[SalesPersonID]
,[OrderDate]
,[ShipDate]
,[OrderStatus]
,[ShipAddress]
,[BillAddress]
,[Quantity]
,[Sales]
,[CreationTime]
FROM Sales.Orders
UNION
SELECT
'OrdersArchive' AS SourceTable
,[OrderID]
,[ProductID]
,[CustomerID]
,[SalesPersonID]
,[OrderDate]
,[ShipDate]
,[OrderStatus]
,[ShipAddress]
,[BillAddress]
,[Quantity]
,[Sales]
,[CreationTime]
FROM Sales.OrdersArchive
ORDER BY OrderID

/*
Use:
#2: Delta Detection:
		Identifying the difference or changes between two batches of data
#3: Data Completness check
		EXCEPT operator can be used to compare tables to detect 
		discrepancies between databases.