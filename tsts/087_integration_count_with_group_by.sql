-- Integration test: count_with_group_by
SELECT status, COUNT(*) FROM orders GROUP BY status;
