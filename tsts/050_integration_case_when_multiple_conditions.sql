-- Integration test: case_when_multiple_conditions
SELECT student, CASE WHEN score >= 90 THEN 'A' WHEN score >= 70 THEN 'B' ELSE 'C' END AS grade FROM scores;
