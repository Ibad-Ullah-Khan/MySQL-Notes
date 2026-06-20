/* CONDITIONAL AGGREGATION
	Apply aggregate functions only on subsets of data that 
	fulfill certain conditions.*/

SELECT
    CustomerID,
    SUM(CASE
        WHEN Sales > 30 THEN 1
        ELSE 0
    END) TotalOrdersHigh,
    COUNT(*) TotalOrders
FROM Sales.Orders
GROUP BY CustomerID

SELECT * FROM Sales.Orders;