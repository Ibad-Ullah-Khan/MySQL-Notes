/* Comparision Use Case:
Compare the current value and aggregated function of window function 

TASK:
   Find the Percentage Contribution of Each Product's Sales to the Total Sales
*/

SELECT
	OrderID,
	ProductID,
	Sales,
	SUM(Sales) OVER() totalSales,
	SUM(Sales) OVER(PARTITION BY ProductID) TotalsalesPerProduct,
	ROUND(CAST(Sales AS FLOAT)/SUM(Sales) OVER() * 100,2) Percentage
FROM Sales.Orders;