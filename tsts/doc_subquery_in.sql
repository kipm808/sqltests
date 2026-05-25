-- Subquery with IN
SELECT FirstName, LastName
FROM Employees
WHERE Department IN (
  SELECT DISTINCT Department
  FROM Employees
  WHERE EmployeeId < 5
);
