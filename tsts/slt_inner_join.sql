-- INNER JOIN
SELECT e1.FirstName, e1.LastName, e2.FirstName AS ColleagueFirstName
FROM Employees e1
INNER JOIN Employees e2 ON e1.Department = e2.Department
WHERE e1.EmployeeId < e2.EmployeeId
ORDER BY e1.EmployeeId;
