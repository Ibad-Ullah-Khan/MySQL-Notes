DROP INDEX idx_DBCustomers_CustomerID ON Sales.DBCustomers;

-- Let's create Cluster column store

CREATE CLUSTERED COLUMNSTORE INDEX idx_DBCustomer_CS
ON Sales.DBCustomers;

-- You cannot create multiple columnstore indexes
DROP INDEX idx_DBCustomer_CS
ON Sales.DBCustomers;

CREATE NONCLUSTERED COLUMNSTORE INDEX idx_DBCustomer_CS_FistName
ON Sales.DBCustomers (FirstName);