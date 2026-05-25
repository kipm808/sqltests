-- Integration test: date_func_dateadd_years
SELECT DATEADD(year, 2, signdate) AS expiry FROM contracts;
