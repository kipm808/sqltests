-- Integration test: having_with_order_by
SELECT dept, COUNT(*) FROM sales GROUP BY dept HAVING COUNT(*) > 1 ORDER BY dept ASC;
