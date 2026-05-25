-- ORDER BY multiple columns mixed direction
SELECT Department, EmployeeId, FirstName FROM Employees ORDER BY Department ASC, EmployeeId DESC;
SELECT FirstName, LastName, EmployeeId FROM Employees ORDER BY FirstName DESC, EmployeeId ASC;
