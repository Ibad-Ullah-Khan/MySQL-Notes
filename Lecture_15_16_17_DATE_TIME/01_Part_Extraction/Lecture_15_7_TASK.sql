/* TASK:
		Shows all orders that were placed in the month of feburery */

SELECT*
FROM Sales.Orders
WHERE MONTH(OrderDate) = 2

-- Filtering the data using integer is faster then string