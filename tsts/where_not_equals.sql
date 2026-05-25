-- WHERE with NOT and <>
SELECT FirstName, LastName FROM Employees WHERE NOT (Department = 'IT');
SELECT FirstName, LastName FROM Employees WHERE Department <> 'HR';
SELECT FirstName, LastName FROM Employees WHERE NOT (EmployeeId > 5);
