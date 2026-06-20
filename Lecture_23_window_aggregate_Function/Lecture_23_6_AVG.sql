
/* TASK:
   - Find the Average Sales Across All Orders 
   - Find the Average Sales for Each Product
   - Additionaly provide details such is OrderID,OrderDate
*/

SELECT
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	AVG(COALESCE(Sales,0)) OVER() avgSale,
	AVG(COALESCE(Sales,0)) OVER(PARTITION BY ProductID) avgSalesperProduct,
	-- COALESCE handle the null
	AVG(Sales) OVER () AS AvgSales,
    AVG(Sales) OVER (PARTITION BY ProductID) AS AvgSalesByProduct
FROM Sales.Orders

/* TASK:
   Find the Average Scores of Customers
*/
SELECT
	CustomerID,
	Score,
	AVG(COALESCE(Score,0)) OVER() AvgScore,
	AVG(Score) OVER()AvgwithNULL
FROM Sales.Customers