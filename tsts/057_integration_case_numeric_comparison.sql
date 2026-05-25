-- Integration test: case_numeric_comparison
SELECT name, CASE WHEN age < 18 THEN 'Minor' WHEN age >= 65 THEN 'Senior' ELSE 'Adult' END AS category FROM ages;
