-- Integration test: date_func_datediff_months
SELECT DATEDIFF(month, start, end) AS months FROM periods;
