-- Integration test: subquery_in_where_clause
SELECT * FROM employees WHERE dept_id IN (SELECT id FROM departments WHERE active = '1');
