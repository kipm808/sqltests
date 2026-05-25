-- COALESCE with multiple arguments
SELECT COALESCE(NULL, NULL, 'third') AS result;
SELECT COALESCE(NULL, 'second', 'third') AS result;
SELECT COALESCE('first', 'second', 'third') AS result;
SELECT COALESCE(NULL, NULL, NULL, 'fourth') AS result;
