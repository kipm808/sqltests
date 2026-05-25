-- Integration test: sum_with_where_on_derived_table
SELECT SUM(x) AS total FROM (VALUES (1), (2), (4), (8)) t(x) WHERE x < 5;
