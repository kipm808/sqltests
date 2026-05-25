-- Integration test: union_one_empty_table
SELECT name FROM full UNION SELECT name FROM empty;
