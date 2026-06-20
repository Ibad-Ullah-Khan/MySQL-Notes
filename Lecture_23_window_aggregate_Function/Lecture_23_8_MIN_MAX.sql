/* MIN:
		Returns the lowest value in a window
   MIX: 
		Returns the heighest value in a window 

TASK:
   Find the Highest and Lowest Sales across all orders
   Find the Highest and lowest Sales for each product
   Additionaly provide details such as OrderID,OrderDate,
*/

SELECT
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	MIN(Sales) OVER() MinValue,
	MAX(Sales) OVER() Maxvalue,
	MIN(Sales) OVER(PARTITION BY ProductID) MinInProduct,
	MAX(Sales) OVER(PARTITION BY ProductID) MaxInProduct
FROM Sales.Orders