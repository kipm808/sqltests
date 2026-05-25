-- CASE in WHERE clause
SELECT FirstName, LastName, Department FROM Employees
WHERE CASE
  WHEN Department = 'IT' THEN 1
  WHEN Department = 'HR' THEN 1
  ELSE 0
END = 1;
