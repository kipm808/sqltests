-- Nested CASE expressions
SELECT FirstName, LastName, EmployeeId,
  CASE
    WHEN EmployeeId < 5 THEN
      CASE
        WHEN EmployeeId <= 2 THEN 'Very Low'
        ELSE 'Low'
      END
    ELSE 'High'
  END AS Level
FROM Employees;
