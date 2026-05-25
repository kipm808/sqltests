-- Integration test: decimal_arithmetic_precision
SELECT CASE WHEN (0.2 + 0.2 - 0.3) = 0.1 THEN 1 ELSE 0 END AS r;
