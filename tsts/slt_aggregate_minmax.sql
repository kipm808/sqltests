-- MIN and MAX aggregates
SELECT MIN(EmployeeId) AS minimum, MAX(EmployeeId) AS maximum FROM Employees;
SELECT Department, MIN(EmployeeId) AS minimum, MAX(EmployeeId) AS maximum
FROM Employees
GROUP BY Department;
