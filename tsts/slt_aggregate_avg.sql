-- AVG aggregate
SELECT AVG(EmployeeId) AS average FROM Employees;
SELECT Department, AVG(EmployeeId) AS average FROM Employees GROUP BY Department;
