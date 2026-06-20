/* TASK 1: 
   Calculate the Total Sales Across All Orders 
*/

SELECT
SUM(Sales) Total_sales
FROM Sales.Orders

/* TASK 2: 
   Calculate the Total Sales for Each Product 
*/

SELECT
	ProductID,
	SUM(Sales) Total_Sales
FROM Sales.Orders
GROUP BY ProductID


/* TASK 3: 
   Find the total sales across all orders,
   additionally providing details such as OrderID and OrderDate 
*/
SELECT
	OrderID,
	OrderDate,
	ProductID
FROM Sales.Orders
--GROUP BY ProductID : We can use Group By according to the rule
/* GROUP BY Rule:
			All columns in select must be included in Group By 
   GROUP BY LIMITS
			Can't do aggregations and provide details at same time*/

-- So that's why we use Window functions