/* CUME_DIST():
			Cumulative Distribution calculates the distribution of data points
			within a window\

   CUME_DIST = position no/ no of rows
   -> For the same value, position no will be use from the last row 
   */


	
/* TASK 9:
   Find Products that Fall Within the Highest 40% of the Prices
*/
SELECT 
    Product,
    Price,
    DistRank,
    CONCAT(DistRank * 100, '%') AS DistRankPerc
FROM (
    SELECT
        Product,
        Price,
        CUME_DIST() OVER (ORDER BY Price DESC) AS DistRank
    FROM Sales.Products
) AS PriceDistribution
WHERE DistRank <= 0.4;

-- CUME_DIST() → "How much data is below me?