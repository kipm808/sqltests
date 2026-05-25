-- AVG variations
SELECT AVG(EmployeeId) AS average_id FROM Employees;
SELECT AVG(EmployeeId) AS it_avg FROM Employees WHERE Department = 'IT';
SELECT AVG(EmployeeId) AS hr_avg FROM Employees WHERE Department = 'HR';
