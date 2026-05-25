-- SELECT with string concatenation
SELECT FirstName + ' ' + LastName AS FullName FROM Employees;
SELECT 'Emp: ' + FirstName AS Label FROM Employees;
SELECT FirstName + ', ' + LastName + ' (' + Department + ')' AS Description FROM Employees;
