-- Simple CASE expression
SELECT FirstName, LastName,
  CASE Department
    WHEN 'IT' THEN 'Technology'
    WHEN 'HR' THEN 'Human Resources'
    ELSE 'Other'
  END AS DepartmentName
FROM Employees;
