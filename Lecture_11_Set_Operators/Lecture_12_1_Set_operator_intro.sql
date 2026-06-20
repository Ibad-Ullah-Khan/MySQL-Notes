/* SET OPERATORS:
				Set operations in SQL combine the results of multiple queries 
				into a single result set.
-> Use to join rows of two tables
# Rules:
1: -> Set operator can be used in almost all clauses
2: -> Number of columns in each table must be the same
Example: */
SELECT
FirstName, --If there is another column this will rise an error
LastName
FROM Sales.Customers
UNION
SELECT
FirstName,
LastName
FROM Sales.Employees

/* 
#3 -> Data types of columns in each query must be compatible(same)
#4 -> The order of the columns in each query must be the same.
#5 -> The column names in the result set are determined by the column
	  names specified in the first query.
#6 -> Even if all rules are met and SQL shows no errors, the result 
	  may be incorrect.
      Incorrect column selection leads to inaccurate results.
Example: */

SELECT
FirstName,	--> The result is not correct b/c we map wrong columns
LastName
FROM Sales.Customers
UNION
SELECT
LastName,
FirstName
FROM Sales.Employees

/*
Rules of Set Operators
#1 RULE | ORDER BY can be used only once
#2 RULE | Same Number of Columns
#3 RULE | Matching Data Types
#4 RULE | Same Order of Columns
#5 RULE | First Query Controls Aliases
#6 RULE | Mapping correct columns*/