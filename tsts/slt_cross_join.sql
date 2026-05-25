-- CROSS JOIN (Cartesian product)
SELECT e1.FirstName, e2.LastName
FROM (SELECT TOP 2 FirstName FROM Employees ORDER BY EmployeeId) e1
CROSS JOIN (SELECT TOP 2 LastName FROM Employees ORDER BY EmployeeId) e2;
