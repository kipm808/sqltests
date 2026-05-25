-- WHERE with all comparison operators
SELECT COUNT(*) AS eq FROM Employees WHERE EmployeeId = 1;
SELECT COUNT(*) AS ne FROM Employees WHERE EmployeeId <> 1;
SELECT COUNT(*) AS gt FROM Employees WHERE EmployeeId > 5;
SELECT COUNT(*) AS lt FROM Employees WHERE EmployeeId < 5;
SELECT COUNT(*) AS ge FROM Employees WHERE EmployeeId >= 5;
SELECT COUNT(*) AS le FROM Employees WHERE EmployeeId <= 5;
