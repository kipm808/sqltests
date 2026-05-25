-- Simple CASE with two WHEN clauses
SELECT FirstName, LastName,
  CASE Department
    WHEN 'IT' THEN 'Technology'
    WHEN 'HR' THEN 'Human Resources'
  END AS DeptName
FROM Employees;
