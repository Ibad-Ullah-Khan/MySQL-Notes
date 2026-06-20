/* LAST_VALUE():
				Access a value from the last row of the window

   Sytax:
		LAST_VALUE(column_name) 
        OVER (
            [PARTITION BY partition_column]  -- optional
            ORDER BY order_column
            [ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING]  -- important
        )

TASK 3:
   Find the Lowest and Highest Sales for Each Product,
   and determine the difference between the current Sales and the lowest Sales for each Product.
*/
SELECT
    OrderID,
    ProductID,
    Sales,
    FIRST_VALUE(Sales) OVER (PARTITION BY ProductID ORDER BY Sales) AS LowestSales,
    LAST_VALUE(Sales) OVER (PARTITION BY ProductID ORDER BY Sales 
                            ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
                            ) AS HighestSales,
    Sales - FIRST_VALUE(Sales) OVER (PARTITION BY ProductID ORDER BY Sales) AS SalesDifference
FROM Sales.Orders;