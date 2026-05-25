-- ORDER BY multiple columns same direction
SELECT Department, FirstName, LastName FROM Employees ORDER BY Department ASC, LastName ASC;
SELECT Department, EmployeeId FROM Employees ORDER BY Department DESC, EmployeeId DESC;
