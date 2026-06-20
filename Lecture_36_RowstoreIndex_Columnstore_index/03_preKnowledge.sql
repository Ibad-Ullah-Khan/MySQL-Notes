/*

Question:
	You said prevously that index donot store data but store the pointer,
	so how we can say that clustered index store data physcially and
	non clustered store logicaly

Answer:

There are two different things being mixed:

1. Index structure (concept)
	A structure that helps fast lookup
	Usually stores:
	key value
	pointer (row address)

This is what you’re thinking of when you say:
	“index stores pointers, not data”
That is true for non-clustered index.

2. Clustered index (special case)
	A clustered index is not just a pointer structure.
	It actually defines how the table itself is stored on disk.

So in this case:
	The table IS the index structure
	There is no separate “data vs index layer”

--------------------------------------------------------------------------------

1. Non-Clustered Index (your pointer idea is correct)
Structure:
	Name     index:
	Ali  → Row address 10
	Sara → Row address 25
	John → Row address 40
Key idea:
Stores keys + pointers
	CREATE INDEX idx_id ON Employees(id);
	Key = id values (1, 2, 3)
	Pointer = location of rows

Actual data is stored separately in the table
So your statement is correct here:
	“It stores pointers, not full data”

2. Clustered Index (special case)
Now the important part:
	In a clustered index:
	The leaf level of the index = actual table data

So instead of:
	Index → pointer → data
It becomes:
	Index = data
Physically on disk:
	[1, Ali, 50000]
	[2, Sara, 70000]
	[3, John, 60000]

This is BOTH:
	data
	clustered index structure

------------------------------------------------------------------------------

You said:
	index stores pointer, so how can clustered store data physically?”
Answer:
Because clustered index is not a separate index layer
It is:
the physical organization of the table itself