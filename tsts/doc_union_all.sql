-- UNION ALL to include duplicates
SELECT FirstName, LastName FROM Employees WHERE Department = 'IT'
UNION ALL
SELECT FirstName, LastName FROM Employees WHERE Department = 'IT';
