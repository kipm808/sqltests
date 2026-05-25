-- Integration test: null_handling_in_where_clause
SELECT id FROM tasks WHERE status IS NULL;
