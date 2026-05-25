-- Searched CASE with ELSE
SELECT FirstName, LastName, Department,
  CASE
    WHEN Department = 'IT' THEN 'Technical'
    WHEN Department = 'HR' THEN 'Administrative'
    ELSE 'Unknown'
  END AS Category
FROM Employees;
