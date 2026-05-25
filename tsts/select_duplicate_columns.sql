-- SELECT same column multiple times
SELECT FirstName, FirstName AS FirstName2 FROM Employees;
SELECT EmployeeId, EmployeeId AS Id1, EmployeeId AS Id2 FROM Employees;
