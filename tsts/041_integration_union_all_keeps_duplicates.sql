-- Integration test: union_all_keeps_duplicates
SELECT name FROM table1 UNION ALL SELECT name FROM table2;
