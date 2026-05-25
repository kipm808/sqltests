-- INNER JOIN with multiple conditions
SELECT e1.EmployeeId, e1.FirstName, e2.EmployeeId AS OtherId
FROM Employees e1
INNER JOIN Employees e2 ON e1.Department = e2.Department AND e1.EmployeeId < e2.EmployeeId
WHERE e1.Department = 'IT'
ORDER BY e1.EmployeeId;
