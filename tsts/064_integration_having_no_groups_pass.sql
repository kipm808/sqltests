-- Integration test: having_no_groups_pass
SELECT category, COUNT(*) FROM items GROUP BY category HAVING COUNT(*) > 5;
