-- Searched CASE expression
SELECT FirstName, LastName, EmployeeId,
  CASE
    WHEN EmployeeId < 5 THEN 'Early Hire'
    WHEN EmployeeId >= 5 AND EmployeeId < 10 THEN 'Mid Hire'
    ELSE 'Recent Hire'
  END AS HireCategory
FROM Employees;
