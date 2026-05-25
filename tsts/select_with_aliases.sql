-- SELECT with column aliases
SELECT FirstName AS First, LastName AS Last FROM Employees;
SELECT EmployeeId AS ID, Department AS Dept FROM Employees;
SELECT FirstName + ' ' + LastName AS FullName FROM Employees;
