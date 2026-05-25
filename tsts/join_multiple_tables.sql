-- Multiple self-joins
SELECT e1.FirstName AS First, e2.FirstName AS Second, e3.FirstName AS Third
FROM Employees e1
INNER JOIN Employees e2 ON e1.Department = e2.Department AND e1.EmployeeId < e2.EmployeeId
INNER JOIN Employees e3 ON e2.Department = e3.Department AND e2.EmployeeId < e3.EmployeeId
WHERE e1.Department = 'IT'
ORDER BY e1.EmployeeId, e2.EmployeeId, e3.EmployeeId;
