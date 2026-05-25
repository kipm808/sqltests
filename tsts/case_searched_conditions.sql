-- Searched CASE with conditions
SELECT FirstName, LastName, EmployeeId,
  CASE
    WHEN EmployeeId < 3 THEN 'Low'
    WHEN EmployeeId >= 3 AND EmployeeId < 10 THEN 'Medium'
    WHEN EmployeeId >= 10 THEN 'High'
  END AS IdRange
FROM Employees;
