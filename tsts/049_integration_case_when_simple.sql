-- Integration test: case_when_simple
SELECT name, CASE WHEN salary > 50000 THEN 'High' ELSE 'Low' END AS level FROM employees;
