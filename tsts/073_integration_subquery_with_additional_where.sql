-- Integration test: subquery_with_additional_where
SELECT * FROM employees WHERE dept_id IN (SELECT id FROM departments) AND salary = '60000';
