-- ISNULL to replace NULL values
SELECT FirstName, LastName, ISNULL(Email, 'unknown') AS Email
FROM Employees;
