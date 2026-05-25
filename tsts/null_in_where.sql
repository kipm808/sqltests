-- NULL in WHERE clauses
SELECT FirstName, LastName, Email FROM Employees WHERE Email IS NULL;
SELECT FirstName, LastName, Email FROM Employees WHERE Email IS NOT NULL;
SELECT COUNT(*) AS null_emails FROM Employees WHERE Email IS NULL;
SELECT COUNT(*) AS not_null_emails FROM Employees WHERE Email IS NOT NULL;
