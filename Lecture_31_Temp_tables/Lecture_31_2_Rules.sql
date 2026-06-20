

--This will not work

SELECT *
FROM dbo.#orders


/*
1. Same Window Only
The Rule: The table stays inside the "tab" where you created it.
The Test: If you create it in Query Tab 1, you cannot see or use it in Query 
	Tab 2. It is private to that specific connection.

2. Close to Delete
The Rule: When you close the tab, the table is gone forever.
The Test: Close your query window and look at the tempdb folder in your 
	sidebar—the table will disappear because the database automatically 
	"shreds" the notebook when you leave.
*/