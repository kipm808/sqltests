-- UNION to combine results
SELECT FirstName, LastName FROM Employees WHERE Department = 'IT'
UNION
SELECT FirstName, LastName FROM Employees WHERE Department = 'HR';
