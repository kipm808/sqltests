-- Integration test: date_func_combined
SELECT GETDATE() AS now, DATEADD(day, 30, created) AS due, DATEDIFF(day, created, '2026-01-31') AS age FROM tasks;
