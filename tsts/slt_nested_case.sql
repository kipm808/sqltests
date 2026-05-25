-- Nested CASE expressions
SELECT EmployeeId,
  CASE
    WHEN EmployeeId < 5 THEN
      CASE
        WHEN EmployeeId < 3 THEN 'Very Early'
        ELSE 'Early'
      END
    ELSE 'Later'
  END AS Category
FROM Employees
ORDER BY EmployeeId;
