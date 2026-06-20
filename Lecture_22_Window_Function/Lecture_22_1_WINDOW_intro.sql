/* WINODW FUNCTIONS
	A window function performs a calculation across a set of rows related
	to the current row without collapsing the rows..

GROUP BY                 :             WINDOW

-> Retruns a single row		-> Returns a results for each row
   for each group 
-> Changes the granularty	-> grnaularity stays the same
   (level of detail)
-> Use:						-> Use:
	  Simple Aggregation		Aggregation + keep details
-> it has only aggregate	-> More then Aggregate Function
   functions

   */

   SELECT
   ProductID,
   SUM(Sales) OVER()
   FROM Sales.Orders

   SELECT
   ProductID,
   SUM(Sales)
   FROM Sales.Orders
   GROUP BY ProductID

-- Window Function returns a results for each row