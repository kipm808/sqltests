-- Integration test: sum_with_group_by
SELECT region, SUM(amount) FROM sales GROUP BY region;
