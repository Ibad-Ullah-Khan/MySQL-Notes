/* NTILE():
divides rows into n equal groups (buckets) and assigns a group number to each row.

*/

SELECT
OrderID,
Sales,
NTILE(1) OVER (ORDER BY Sales) oneBucket,
NTILE(3) OVER (ORDER BY Sales) threeBucket
FROM Sales.Orders

/*
BucketSize = no of rows/bucket number
If odd number of rows:
					One Bucket size will get extra one and will come first*/