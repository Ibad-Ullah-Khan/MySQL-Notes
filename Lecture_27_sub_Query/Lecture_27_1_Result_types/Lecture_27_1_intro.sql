/* 1. Result Types (The "What")
			This group classifies a subquery by the shape of the data it spits out. 
			This is critical because the outer query needs to know if it's receiving 
			a single value or a whole pile of data.

Scalar: Returns exactly one value (one row, one column). 
		Example: Finding the average price of all products.*/
		SELECT
		AVG(Sales)
		FROM Sales.Orders;
/*
Row:    Returns a multiple rows with single columns.*/
		SELECT
		Sales
		FROM Sales.Orders;
/*
Table:	Returns one or more columns and multiple rows. 
		This is essentially a temporary table.*/

		SELECT
		Sales,
		OrderId,
		OrderDate
		FROM Sales.Orders;