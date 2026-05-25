-- Integration test: cte_with_projection
WITH SalesTeam AS (SELECT name, salary FROM employees WHERE dept = 'Sales') SELECT name FROM SalesTeam;
