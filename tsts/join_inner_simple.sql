-- Simple INNER JOIN on same table
SELECT e1.FirstName, e1.LastName, e2.FirstName AS ColleagueFirst, e2.LastName AS ColleagueLast
FROM Employees e1
INNER JOIN Employees e2 ON e1.Department = e2.Department AND e1.EmployeeId <> e2.EmployeeId
ORDER BY e1.EmployeeId, e2.EmployeeId;
