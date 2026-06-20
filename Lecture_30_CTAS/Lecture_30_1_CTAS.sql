/*
CREATE TABLE AS SELECT (CTAS):
	Create a new table based on the result of an SQL query.

Difference between CTAS and VIEW:

		CTAS                     |                VIEW
1:The query of CTAS has				1:The query of view has not yet been executed
been executed already				  Mean(When you create a view, SQL does NOT run the query immediately 										run the query immediately)
means(When you run this command				It only saves the query for later use)
the database executes the query     2:Querying Views is Slower than querying 
immediately and saves the results      CTAS tables
into a brand-new, physical table)
									3: Get fresh data
2: querying CTAS tables is faster
 then Querying Views

3: Get Old data


WHY CTAS?
		View is slow and that's why

