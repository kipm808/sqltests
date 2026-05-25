-- Self-join to find sequential employees
SELECT e1.EmployeeId AS CurrentId, e1.FirstName AS CurrentName,
       e2.EmployeeId AS NextId, e2.FirstName AS NextName
FROM Employees e1
LEFT JOIN Employees e2 ON e2.EmployeeId = e1.EmployeeId + 1
WHERE e1.EmployeeId < 11
ORDER BY e1.EmployeeId;
