/* Location / Clauses:
		It describes where the subquery is used inside the outer query.
		Subqueries can appear in different parts (clauses) of a SQL statement
		The “location” determines how the outer query interprets the subquery result


1:WHERE Clause
	Filters rows based on subquery result */

	SELECT Name
	FROM StudentResult
	WHERE Marks > (SELECT AVG(Marks) FROM StudentResult);

/*
2:FROM Clause
	Treat subquery as a table / derived table */
	SELECT *
	FROM (SELECT Name, Marks FROM StudentResult) AS Sub;

/*
3:SELECT Clause
	Subquery returns a value for each row */
	SELECT Name,
       (SELECT AVG(Marks) FROM StudentResult) AS AvgMarks
	FROM StudentResult;

/*
4:HAVING Clause
	Subquery used to filter aggregated groups */
	SELECT 
		Region, 
		SUM(Sales)
	FROM SalesData
	GROUP BY Region
	HAVING SUM(Sales) > (SELECT AVG(Sales) FROM SalesData);