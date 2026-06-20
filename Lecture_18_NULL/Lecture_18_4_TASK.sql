-- Joining the tables
SELECT 
    a.year, 
    a.type, 
    a.orders, 
    b.sales
FROM Table1 a
JOIN Table2 b
    ON a.year = b.year
    AND ISNULL(a.type, '') = ISNULL(b.type, '');

-- Without ISNULL Function

SELECT 
    a.year, 
    a.type, 
    a.orders, 
    b.sales
FROM Table1 a
JOIN Table2 b
    ON a.year = b.year
    AND a.type = b.type;

SELECT * FROM Table1;
SELECT * FROM Table2;
