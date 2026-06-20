-- We can store the data back in our database

SELECT * 
INTO #OrdersDeliverd
FROM Sales.Orders
WHERE OrderStatus = 'Delivered';

SELECT *
INTO orderShipped
FROM #OrdersDeliverd;

--Why we use