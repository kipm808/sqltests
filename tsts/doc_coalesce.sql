-- COALESCE to handle NULL values
SELECT FirstName, LastName, COALESCE(Email, 'no-email@example.com') AS Email
FROM Employees;
