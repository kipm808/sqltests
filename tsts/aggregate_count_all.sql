-- COUNT(*) variations
SELECT COUNT(*) AS total FROM Employees;
SELECT COUNT(*) AS it_count FROM Employees WHERE Department = 'IT';
SELECT COUNT(*) AS hr_count FROM Employees WHERE Department = 'HR';
SELECT COUNT(*) AS high_ids FROM Employees WHERE EmployeeId > 5;
