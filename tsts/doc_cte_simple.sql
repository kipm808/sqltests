-- Common Table Expression (CTE)
WITH ITEmployees AS (
  SELECT FirstName, LastName, EmployeeId
  FROM Employees
  WHERE Department = 'IT'
)
SELECT FirstName, LastName
FROM ITEmployees
ORDER BY EmployeeId;
