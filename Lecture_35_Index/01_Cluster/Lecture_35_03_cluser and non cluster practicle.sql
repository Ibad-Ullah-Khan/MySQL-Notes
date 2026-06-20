SELECT *
INTO Sales.DBCustomers
FROM Sales.Customers;

SELECT * FROM Sales.DBCustomers
WHERE CustomerID = 1; 
/*
It will perform a full table scan to find CustomerID = 1 
because the data is stored as a heap cluster and is not indexed.
*/

-- Let's Cluster it

CREATE CLUSTERED INDEX idx_DBCustomers_CustomerID
ON Sales.DBCustomers (CustomerID)

--If we want to add another cluster index in will show error

CREATE CLUSTERED INDEX idx_DBCustomers_firstName
ON Sales. DBCustomers (firstName) -- Error

-- if we want to change first we need to drop

DROP INDEX idx_DBCustomers_CustomerID ON Sales.DBCustomers

-- Creating non cluster index

CREATE NONCLUSTERED INDEX idx_DBCustomer_lastName
ON Sales.DBCustomers (LastName)

-- Let's Create another non cluster index

CREATE INDEX idx_DBCustomer_firstName
ON Sales.DBCustomers (FirstName)

--Composite index = index that uses more than one column

CREATE INDEX idx_DBCustomer_CountrySource
ON Sales.DBCustomers ( Country, Score)

-- The column of index order must match in your query

/*
Leftmost Prefix Rule
Index works only if your query filters start from the first column
in the index and follow its order.