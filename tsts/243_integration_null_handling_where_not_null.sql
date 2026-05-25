-- Integration test: null_handling_where_not_null
SELECT id FROM employees WHERE manager_id IS NOT NULL;
