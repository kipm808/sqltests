-- EXCEPT operator (SQL Server) / MINUS (Oracle)
SELECT FirstName FROM Employees WHERE Department = 'IT'
EXCEPT
SELECT FirstName FROM Employees WHERE EmployeeId > 10;
