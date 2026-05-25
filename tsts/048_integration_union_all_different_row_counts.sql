-- Integration test: union_all_different_row_counts
SELECT val FROM small UNION ALL SELECT val FROM large;
