-- ORDER BY with WHERE clause
SELECT FirstName, LastName, Department FROM Employees WHERE Department = 'IT' ORDER BY LastName ASC;
SELECT FirstName, LastName, EmployeeId FROM Employees WHERE EmployeeId > 5 ORDER BY EmployeeId DESC;
