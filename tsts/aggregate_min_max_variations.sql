-- MIN and MAX variations
SELECT MIN(EmployeeId) AS min_id, MAX(EmployeeId) AS max_id FROM Employees;
SELECT MIN(FirstName) AS first_alpha, MAX(FirstName) AS last_alpha FROM Employees;
SELECT MIN(EmployeeId) AS it_min, MAX(EmployeeId) AS it_max FROM Employees WHERE Department = 'IT';
