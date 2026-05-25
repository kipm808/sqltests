-- LEFT JOIN with WHERE clause
SELECT e1.FirstName, e1.Department, e2.FirstName AS ManagerFirst
FROM Employees e1
LEFT JOIN Employees e2 ON e1.Department = e2.Department AND e2.EmployeeId < e1.EmployeeId
WHERE e1.EmployeeId > 5
ORDER BY e1.EmployeeId;
