
/* TASK 4:
   - Find the Total Sales Across All Orders 
   - Find the Total Sales for Each Product
   - Additionaly provide details such is OrdersID, OrdersDate
*/

SELECT
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	SUM(Sales) OVER() TotalSales,
	SUM(Sales) OVER(PARTITION BY ProductID) TotalSalesbyProduct
FROM Sales.Orders