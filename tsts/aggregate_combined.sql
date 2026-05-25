-- Multiple aggregates together
SELECT
  COUNT(*) AS total,
  SUM(EmployeeId) AS sum_ids,
  AVG(EmployeeId) AS avg_id,
  MIN(EmployeeId) AS min_id,
  MAX(EmployeeId) AS max_id
FROM Employees;
