-- Simple CASE with ELSE
SELECT FirstName, LastName,
  CASE Department
    WHEN 'IT' THEN 'Tech'
    WHEN 'HR' THEN 'People'
    ELSE 'Other'
  END AS DeptCode
FROM Employees;
