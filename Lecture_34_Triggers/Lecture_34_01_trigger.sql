/*
    Trigger:
    A trigger is a special type of stored procedure that automatically executes
    when a specific event happens on a table or view.
*/

CREATE TABLE Sales.EmployeeLogs (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT,
    LogMessage VARCHAR(255),
    LogDate DATE
);

-- Creating Trigger

CREATE TRIGGER try_afterInsertEmpolyee ON Sales.Employees
AFTER INSERT 
AS 
BEGIN
    INSERT INTO Sales.EmployeeLogs(EmployeeID,LogMessage,LogDate)
    SELECT
    EmployeeID,
    'New Employee added =' + CAST(EmployeeID AS VARCHAR),
    GETDATE()
    FROM INSERTED;
END

/*
    INSERTED:
    The INSERTED table is a temporary, system-generated table available
    inside a trigger that stores the new rows being inserted or updated.
*/

-- Retrieving Data from Sales.EmployeeLogs

SELECT * FROM Sales.EmployeeLogs;

-- Inserting Data in Sales.Employees

INSERT INTO Sales.Employees
Values
    (6, 'Maria', 'Doe', 'HR', '1988-01-12', 'F', 80000, 3);