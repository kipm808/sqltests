-- Integration test: union_all_with_where
SELECT name FROM users1 WHERE age < 30 UNION ALL SELECT name FROM users2 WHERE age < 30;
