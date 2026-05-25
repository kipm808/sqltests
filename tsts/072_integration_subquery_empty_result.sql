-- Integration test: subquery_empty_result
SELECT * FROM users WHERE role_id IN (SELECT id FROM roles);
