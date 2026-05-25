-- WHERE with IN list
SELECT FirstName, LastName FROM Employees WHERE EmployeeId IN (1, 3, 10);
SELECT FirstName, LastName FROM Employees WHERE Department IN ('IT', 'HR');
