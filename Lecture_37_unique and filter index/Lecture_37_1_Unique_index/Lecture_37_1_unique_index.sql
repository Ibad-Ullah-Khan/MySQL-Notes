/*
Unique Index
	Ensures no duplicate values exist in specific column.

Benefits
	Enforce uniqueness
	Slightly increase query perfromance


Performance
	Writing to an unique index is slower than non-unique.
	Reading from an unique index is faster than non-unique.
*/

SELECT * FROM Sales.Products;

CREATE UNIQUE NONCLUSTERED INDEX idx_product_category
ON Sales.Products (Category); -- Error

-- It will give us error because it contains duplicates
-- Duplicates in the column will prevent creating unique index

CREATE UNIQUE NONCLUSTERED INDEX idx_product_product
ON Sales.Products (Product);