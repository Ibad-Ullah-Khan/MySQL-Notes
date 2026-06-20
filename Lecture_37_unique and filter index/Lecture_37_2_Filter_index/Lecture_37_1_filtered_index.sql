/*
Filtered Index
	An index that includes only rows meeting the specified conditions.

Benefits
	Targeted Optimization
	Reduce storage: Less data in the index
*/

SELECT * FROM Sales.Customers
WHERE Country = 'USA';

-- Creating Filtered index

CREATE NONCLUSTERED INDEX idx_customer_country
ON Sales.Customers (Country)
WHERE Country = 'USA';