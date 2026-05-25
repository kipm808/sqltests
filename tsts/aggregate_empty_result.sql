-- Aggregates on empty result set
SELECT COUNT(*) AS count FROM Employees WHERE Department = 'NonExistent';
SELECT SUM(EmployeeId) AS sum FROM Employees WHERE Department = 'NonExistent';
SELECT AVG(EmployeeId) AS avg FROM Employees WHERE Department = 'NonExistent';
SELECT MIN(EmployeeId) AS min FROM Employees WHERE Department = 'NonExistent';
SELECT MAX(EmployeeId) AS max FROM Employees WHERE Department = 'NonExistent';
