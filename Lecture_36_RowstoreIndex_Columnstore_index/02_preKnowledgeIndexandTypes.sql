/*
					Pre Knowledge

1. What is an Index?
	An index is a data structure that helps the database find data faster,
		like an index in a book.
Without index:
	SELECT * FROM Employees WHERE id = 100;
	Database scans the whole table (table scan)

With index:
	Database jumps directly to the location

Key Idea: Pointer / Address
	Indexes don’t always store full data.
	They often store:
	Column value (e.g., id = 100)
	A pointer to where the actual row is stored

-------------------------------------------------------------------------------------

Clustered Index:
	A clustered index determines the physical order of data in the table.
	This is actual storage, not just logical.

Key idea:
The table itself is stored in the order of the clustered index.

Example
	If you create:
	CREATE CLUSTERED INDEX idx_id ON Employees(id);
	Then data is stored like:
	[1, Ali, 50000]
	[2, Sara, 70000]
	[3, John, 60000]
	Sorted by id on disk

Important rules:
	Only ONE clustered index per table
	(because data can only be stored one way physically)
Best for:
	Range queries:
	SELECT * FROM Employees WHERE id BETWEEN 1 AND 100;

✔ Very fast because data is physically ordered

-------------------------------------------------------------------------------------

Non-Clustered Index:
	A non-clustered index is separate from the actual data.
	It does NOT change physical storage

Key idea:
	It stores values + pointers to actual rows

Example
	Index on name:
	Ali   → pointer → row1
	John  → pointer → row3
	Sara  → pointer → row2

Data itself is still stored somewhere else (maybe by clustered index)

You can have:
	Many non-clustered indexes
Downside:
	Extra storage
	Slower writes (INSERT/UPDATE must update index too)

-------------------------------------------------------------------------------------

					Clustered vs Non-Clustered

| Feature           | Clustered Index    | Non-Clustered Index          |
| ----------------- | ------------------ | ---------------------------- |
| Storage type      | Physical           | Logical (separate structure) |
| Data order        | Sorted             | Not affecting table order    |
| Number allowed    | 1                  | Many                         |
| Contains full row | Yes                | No (uses pointer)            |

-------------------------------------------------------------------------------------

How this connects to Rowstore / Columnstore

| Concept                | What it controls               |
| ---------------------- | ------------------------------ |
| Rowstore / Columnstore | HOW data is stored (format)    |
| Clustered Index        | HOW data is ordered physically |
| Non-clustered          | HOW data is accessed quickly   |


How data is stored → the format/layout of data (row vs column)
How data is ordered physically → the sequence in which rows are arranged on disk

-------------------------------------------------------------------------------------

1. How Data is Stored (Rowstore vs Columnstore)
This answers:
	“How are values grouped together in memory/disk?”

2. How Data is Ordered Physically (Clustered Index)
This answers:
	“In what sequence are rows placed on disk?”

-------------------------------------------------------------------------------------

Side by Side Differences:

| Aspect       | Storage (Row/Column)    | Physical Order (Clustered)    |
| ------------ | ----------------------- | ----------------------------- |
| Focus        | Structure               | ترتيب (sequence)              |
| Controls     | How data is grouped     | How rows are sorted           |
| Example      | Row vs Column           | Sorted by ID, Name, etc.      |
| Independent? |Yes                      | Yes                           |


-------------------------------------------------------------------------------------

You can have:

Case 1:
	Rowstore + No clustered index
	Rows stored row-wise, but random order
Case 2:
	Rowstore + Clustered index on id
	Rows stored row-wise AND sorted by id
Case 3:
	Columnstore + Clustered columnstore index (SQL Server)
	Data is stored in columnar format using compressed rowgroups;
	the index defines the storage structure of the table, but does
	not maintain row-level ordering
Case 4:
	Columnstore + Non-clustered index
	Data is stored in columnar format; a separate index structure
	is maintained for lookup purposes, but neither the columnstore
	nor the non-clustered index defines physical row ordering