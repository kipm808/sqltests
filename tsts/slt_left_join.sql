-- LEFT JOIN
SELECT e1.FirstName, e1.LastName, e2.FirstName AS ManagerFirstName
FROM Employees e1
LEFT JOIN Employees e2 ON e1.EmployeeId = e2.EmployeeId + 1
ORDER BY e1.EmployeeId;
