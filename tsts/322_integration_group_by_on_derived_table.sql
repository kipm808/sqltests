-- Integration test: group_by_on_derived_table
SELECT category, SUM(amount) AS total FROM (VALUES ('A', 10), ('B', 20), ('A', 30)) t(category, amount) GROUP BY category;
