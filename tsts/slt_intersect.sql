-- INTERSECT operator
SELECT FirstName FROM Employees WHERE Department = 'IT'
INTERSECT
SELECT FirstName FROM Employees WHERE EmployeeId > 5;
