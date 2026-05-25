-- CASE with NULL handling
SELECT FirstName, LastName,
  CASE
    WHEN Email IS NULL THEN 'No Email'
    WHEN Email IS NOT NULL THEN 'Has Email'
  END AS EmailStatus
FROM Employees;
