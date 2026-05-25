-- Integration test: left_join_vs_inner_join_behavior
SELECT * FROM employees LEFT JOIN departments ON employees.dept_id = departments.id;
SELECT * FROM employees INNER JOIN departments ON employees.dept_id = departments.id;
