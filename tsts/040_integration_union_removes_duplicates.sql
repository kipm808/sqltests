-- Integration test: union_removes_duplicates
SELECT name FROM employees UNION SELECT name FROM contractors;
