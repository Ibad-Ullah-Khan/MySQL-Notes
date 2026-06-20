-- <> != : Checks if two values are not equal
--Retrieve all customers from germany who are not from Germany

SELECT* FROM customers
WHERE country != 'Germany'

/* Second method:

SELECT* FROM customers
WHERE country <> 'Germany' */