-- Integration test: decimal_comparison_with_epsilon
SELECT CASE WHEN (1.0 / 3.0 * 3.0) = 1.0 THEN 1 ELSE 0 END AS r;
