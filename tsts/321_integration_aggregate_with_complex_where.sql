-- Integration test: aggregate_with_complex_where
SELECT SUM(x) AS total FROM (VALUES (1), (2), (4), (8)) t(x) WHERE x = 2 OR x < 2;
