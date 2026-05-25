-- SUM variations
SELECT SUM(EmployeeId) AS total_ids FROM Employees;
SELECT SUM(EmployeeId) AS it_sum FROM Employees WHERE Department = 'IT';
SELECT SUM(EmployeeId) AS hr_sum FROM Employees WHERE Department = 'HR';
