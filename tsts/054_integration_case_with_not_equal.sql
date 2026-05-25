-- Integration test: case_with_not_equal
SELECT name, CASE WHEN role != 'admin' THEN 'Standard' ELSE 'Privileged' END AS access FROM users;
