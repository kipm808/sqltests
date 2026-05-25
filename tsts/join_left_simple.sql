-- Simple LEFT JOIN
SELECT e1.EmployeeId, e1.FirstName, e2.EmployeeId AS NextId
FROM Employees e1
LEFT JOIN Employees e2 ON e1.EmployeeId + 1 = e2.EmployeeId
ORDER BY e1.EmployeeId;
