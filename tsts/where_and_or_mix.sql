-- WHERE with AND/OR mix
SELECT FirstName, LastName, Department FROM Employees WHERE (Department = 'IT' AND EmployeeId > 5) OR (Department = 'HR' AND EmployeeId < 5);
