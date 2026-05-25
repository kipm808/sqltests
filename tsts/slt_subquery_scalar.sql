-- Scalar subquery
SELECT FirstName, LastName,
  (SELECT COUNT(*) FROM Employees e2 WHERE e2.Department = e1.Department) AS DeptCount
FROM Employees e1
ORDER BY EmployeeId;
