-- Integration test: date_func_dateadd_negative
SELECT DATEADD(day, -10, date) AS past FROM data;
