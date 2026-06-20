-- Add a new column email to the person table

ALTER TABLE person
ADD email VARCHAR(50) NOT NULL

-- The new column appended to the end of the table

SELECT*
FROM person