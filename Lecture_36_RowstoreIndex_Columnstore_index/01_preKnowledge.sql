/*
					Pre Knowledge

1. What is a Table?
	A table is made of:
	Rows (records) → each row = one complete entry
	Columns (attributes) → each column = one field

2. How data is physically stored
	This is the key idea:
	A database doesn’t just “logically” store tables—it must physically
		store data on disk or memory.
	So the question is:
	Should it store data row by row or column by column?

That leads directly to:

-----------------------------------------------------------------------------------

1): Rowstore (Row-oriented storage)
		Data is stored row by row.
	How it looks internally:
		Row 1 → [1, Ali, 50000]
		Row 2 → [2, Sara, 70000]
		Row 3 → [3, John, 60000]
Key idea:
All values of a single row are stored together.

Best for:
	OLTP systems (transactions)
	Insert / Update / Delete
	Fetching complete rows
Example query:
	SELECT * FROM Employees WHERE id = 2;

✔ Rowstore is fast because:
	It can quickly grab the whole row in one go
❌ Weak for:
	Analytics (e.g., SUM, AVG on large data)
	Reading only a few columns from millions of rows

-----------------------------------------------------------------------------------

2): Columnstore (Column-oriented storage)
	Data is stored column by column.

How it looks internally:
	id     → [1, 2, 3]
	name   → [Ali, Sara, John]
	salary → [50000, 70000, 60000]
Key idea:
	All values of a column are stored together.

Best for:
	OLAP systems (analytics)
	Aggregations like:
	SELECT AVG(salary) FROM Employees;

✔ Why it's fast:
	Reads only the salary column (not entire rows)
	Better compression
	Less disk I/O

❌ Weak for:
	Frequent updates/inserts
	Fetching full rows

-----------------------------------------------------------------------------------

			Rowstore vs Columnstore

| Feature     | Rowstore      | Columnstore         |
| ----------- | ------------- | ------------------- |
| Storage     | Row-wise      | Column-wise         |
| Best for    | Transactions  | Analytics           |
| Reads       | Full rows     | Specific columns    |
| Speed       | Fast for CRUD | Fast for aggregates |
| Compression | Low           | High                |

-----------------------------------------------------------------------------------
