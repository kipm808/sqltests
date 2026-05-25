-- WHERE with NOT IN
SELECT FirstName, LastName FROM Employees WHERE EmployeeId NOT IN (1, 2, 3);
SELECT FirstName, LastName FROM Employees WHERE Department NOT IN ('IT');
