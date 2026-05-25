-- Integration test: date_func_dateadd_days
SELECT DATEADD(day, 7, orderdate) AS delivery FROM orders;
