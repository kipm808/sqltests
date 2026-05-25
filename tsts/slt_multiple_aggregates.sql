-- Multiple aggregates in one query
SELECT
  COUNT(*) AS total_count,
  COUNT(DISTINCT Department) AS unique_depts,
  MIN(EmployeeId) AS min_id,
  MAX(EmployeeId) AS max_id,
  AVG(EmployeeId) AS avg_id,
  SUM(EmployeeId) AS sum_id
FROM Employees;
