/* TASK:
		Find the total number of customers additionaly provide all 
		customer details */

SELECT
*,
COUNT(*) OVER() totalCustomer
FROM Sales.Customers

/* TASK:
		- Find the Total Number of Customers
   - Find the Total Number of Scores for Customers
   - Find the Total Number of Countries
*/
SELECT
    *,
    COUNT(*) OVER () AS TotalCustomersStar,
    COUNT(1) OVER () AS TotalCustomersOne,
    COUNT(Score) OVER() AS TotalScores,
    COUNT(Country) OVER() AS TotalCountries
FROM Sales.Customers;