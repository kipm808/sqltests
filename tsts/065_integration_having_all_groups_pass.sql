-- Integration test: having_all_groups_pass
SELECT type, COUNT(*) FROM data GROUP BY type HAVING COUNT(*) >= 2;
