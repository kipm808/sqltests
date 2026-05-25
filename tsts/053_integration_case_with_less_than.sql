-- Integration test: case_with_less_than
SELECT city, CASE WHEN temp < 32 THEN 'Freezing' ELSE 'Normal' END AS condition FROM temps;
