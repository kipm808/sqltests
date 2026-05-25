-- SUM aggregate
SELECT SUM(EmployeeId) AS total FROM Employees;
SELECT SUM(EmployeeId) AS total FROM Employees WHERE Department = 'IT';
SELECT Department, SUM(EmployeeId) AS total FROM Employees GROUP BY Department;
