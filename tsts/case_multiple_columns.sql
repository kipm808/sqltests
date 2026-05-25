-- Multiple CASE expressions in SELECT
SELECT FirstName, LastName,
  CASE Department WHEN 'IT' THEN 'Tech' ELSE 'Non-Tech' END AS TechStatus,
  CASE WHEN EmployeeId > 5 THEN 'Senior' ELSE 'Junior' END AS Seniority
FROM Employees;
