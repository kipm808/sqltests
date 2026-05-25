-- Integration test: date_func_datediff_days
SELECT DATEDIFF(day, start, end) AS duration FROM projects;
