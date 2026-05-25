-- Integration test: having_count_greater_than
SELECT dept, COUNT(*) FROM employees GROUP BY dept HAVING COUNT(*) > 2;
