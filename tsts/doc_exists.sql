-- EXISTS subquery
SELECT FirstName, LastName
FROM Employees e1
WHERE EXISTS (
  SELECT 1
  FROM Employees e2
  WHERE e2.Department = e1.Department
  AND e2.EmployeeId <> e1.EmployeeId
);
