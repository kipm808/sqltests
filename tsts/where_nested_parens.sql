-- WHERE with nested parentheses
SELECT FirstName, LastName FROM Employees WHERE ((Department = 'IT' OR Department = 'HR') AND (EmployeeId > 2 AND EmployeeId < 11));
