-- Integration test: date_func_datediff_years
SELECT DATEDIFF(year, start, end) AS years FROM spans;
