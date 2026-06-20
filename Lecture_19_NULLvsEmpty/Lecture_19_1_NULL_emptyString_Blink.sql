/* NULL: Means nothing, unknown
   Empty String: Means string has zero character
   Blank Space: Means string has one or more space characters */

WITH Orders AS (
    SELECT 1 Id, 'A' Category UNION
    SELECT 2, NULL UNION
    SELECT 3, '' UNION
    SELECT 4, ' '
)
SELECT*,
DATALENGTH(Category) Categorylen,
DATALENGTH(TRIM(Category)) policy1,
NULLIF(TRIM(Category),'') policy2,
COALESCE(NULLIF(TRIM(Category),''), 'Unknown') policy3
FROM Orders;

-- TRIM: Remove blank spaces