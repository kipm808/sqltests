-- LIKE pattern matching
SELECT CASE WHEN 'hello' LIKE 'hello' THEN 'T' ELSE 'F' END AS result;
SELECT CASE WHEN 'hello' LIKE 'h%' THEN 'T' ELSE 'F' END AS result;
SELECT CASE WHEN 'hello' LIKE '%o' THEN 'T' ELSE 'F' END AS result;
SELECT CASE WHEN 'hello' LIKE '%ll%' THEN 'T' ELSE 'F' END AS result;
SELECT CASE WHEN 'hello' LIKE 'h_llo' THEN 'T' ELSE 'F' END AS result;
SELECT CASE WHEN 'hello' NOT LIKE 'world' THEN 'T' ELSE 'F' END AS result;
