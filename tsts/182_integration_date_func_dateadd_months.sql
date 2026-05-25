-- Integration test: date_func_dateadd_months
SELECT DATEADD(month, 3, startdate) AS future FROM events;
