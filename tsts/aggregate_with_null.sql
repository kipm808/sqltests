-- Aggregates with NULL values
SELECT COUNT(Email) AS count_emails FROM Employees;
SELECT COUNT(*) AS count_all FROM Employees;
SELECT SUM(Email) AS sum_emails FROM Employees;
SELECT AVG(Email) AS avg_emails FROM Employees;
