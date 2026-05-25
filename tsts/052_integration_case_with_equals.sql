-- Integration test: case_with_equals
SELECT id, CASE WHEN status = 'shipped' THEN 'Complete' ELSE 'Incomplete' END AS state FROM orders;
