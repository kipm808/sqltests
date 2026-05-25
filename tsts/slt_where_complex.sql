-- Complex WHERE conditions
SELECT FirstName, LastName, Department, EmployeeId
FROM Employees
WHERE (Department = 'IT' AND EmployeeId > 2)
   OR (Department = 'HR' AND EmployeeId < 10)
ORDER BY EmployeeId;
