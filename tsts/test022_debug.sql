-- Test022 LIKE predicate cases broken down individually

-- Basic LIKE tests
SELECT CASE WHEN 'HELLO' LIKE 'HELLO' THEN 'T' ELSE 'F' END; -- Should be T
SELECT CASE WHEN 'HELLO' LIKE 'HEL%O' THEN 'T' ELSE 'F' END; -- Should be T
SELECT CASE WHEN 'HELLO' LIKE 'HE%%O' THEN 'T' ELSE 'F' END; -- Should be T
SELECT CASE WHEN 'HELLO' LIKE 'H%' THEN 'T' ELSE 'F' END; -- Should be T
SELECT CASE WHEN 'HELLO' LIKE 'H_LLO' THEN 'T' ELSE 'F' END; -- Should be T
SELECT CASE WHEN 'HELLO' LIKE '_ELLO' THEN 'T' ELSE 'F' END; -- Should be T
SELECT CASE WHEN 'HELLO' LIKE '_____' THEN 'T' ELSE 'F' END; -- Should be T
SELECT CASE WHEN 'HELLO' LIKE '_____%' THEN 'T' ELSE 'F' END; -- Should be T
SELECT CASE WHEN 'HELLO' LIKE '%_____%' THEN 'T' ELSE 'F' END; -- Should be T
SELECT CASE WHEN 'HELLO' LIKE '%%%%%%%' THEN 'T' ELSE 'F' END; -- Should be T
SELECT CASE WHEN '%' LIKE '%' THEN 'T' ELSE 'F' END; -- Should be T
SELECT CASE WHEN '_' LIKE '_' THEN 'T' ELSE 'F' END; -- Should be T

-- NOT LIKE tests (case sensitive)
SELECT CASE WHEN 'HELLO' NOT LIKE 'HeLLO' THEN 'T' ELSE 'F' END; -- Should be T
SELECT CASE WHEN 'HELLO' NOT LIKE 'HeL%O' THEN 'T' ELSE 'F' END; -- Should be T

-- ESCAPE clause tests
SELECT CASE WHEN '100%' LIKE '100b%' ESCAPE 'b' THEN 'T' ELSE 'F' END; -- Should be T
SELECT CASE WHEN '1000' NOT LIKE '100b%' ESCAPE 'b' THEN 'T' ELSE 'F' END; -- Should be T
SELECT CASE WHEN '100_' LIKE '100b_' ESCAPE 'b' THEN 'T' ELSE 'F' END; -- Should be T
SELECT CASE WHEN 'b' LIKE 'bb' ESCAPE 'b' THEN 'T' ELSE 'F' END; -- Should be T
SELECT CASE WHEN 'bbb' LIKE 'bbbbbb' ESCAPE 'b' THEN 'T' ELSE 'F' END; -- Should be T

-- NULL semantics
SELECT CASE WHEN ('HELLO' LIKE NULL) IS NULL THEN 'T' ELSE 'F' END; -- Should be T
SELECT CASE WHEN (NULL LIKE NULL) IS NULL THEN 'T' ELSE 'F' END; -- Should be T
