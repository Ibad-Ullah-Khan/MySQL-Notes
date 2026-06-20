 /*PERCENT_RANK():
			Calculates the relative position of each row. 
   PERCENT_RANK = position no -1/ no of rows -1
    -> For the same value position no will be use from the first row*/



/* TASK 9:
   Find the ranking of each product according to the price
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
        PERCENT_RANK() OVER (ORDER BY Price DESC) AS DistRank
    FROM Sales.Products
) AS PriceDistribution;

--PERCENT_RANK() → "Where do I stand in ranking?"