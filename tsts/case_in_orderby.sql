-- CASE in ORDER BY
SELECT FirstName, LastName, Department FROM Employees
ORDER BY CASE Department
  WHEN 'IT' THEN 1
  WHEN 'HR' THEN 2
  ELSE 3
END, LastName;
