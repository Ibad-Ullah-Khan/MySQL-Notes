/*TASK:
        Convert string date into date*/

SELECT
    /*CAST(OrderDate AS DATE) OrderDate,It will give error using directly
    becuse '2025-08' is not valid date so first we will clean invalid dates*/
    OrderDate,
    ISDATE(OrderDate) validDate,
    CASE WHEN ISDATE(OrderDate) = 1 THEN CAST(OrderDate AS DATE)
    END NewOrderDate
FROM
(
    SELECT '2025-08-20' AS OrderDate UNION
    SELECT '2025-08-21' UNION
    SELECT '2025-08-23' UNION
    SELECT '2025-08'
) t