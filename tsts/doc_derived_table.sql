-- Derived table (inline view)
SELECT d.Department, d.EmpCount
FROM (
  SELECT Department, COUNT(*) AS EmpCount
  FROM Employees
  GROUP BY Department
) AS d
WHERE d.EmpCount > 1;
