-- Bisect test022 to find failing condition

-- Test first half of conditions
SELECT CASE WHEN (1=1
    AND 'HELLO' LIKE 'HELLO'
    AND 'HELLO' LIKE 'HEL%O'
    AND 'HELLO' LIKE 'HE%%O'
    AND 'HELLO' LIKE 'H%'
    AND 'HELLO' LIKE 'H_LLO'
    AND 'HELLO' LIKE '_ELLO'
    AND 'HELLO' LIKE '_____'
    AND 'HELLO' LIKE '_____%'
    AND 'HELLO' LIKE '%_____%'
    AND 'HELLO' LIKE '%%%%%%%'
    AND 'HELLO' LIKE '%%%%%%%'
    AND '%' LIKE '%'
    AND '_' LIKE '_'
    AND 'HELLO' NOT LIKE 'HeLLO'
    AND 'HELLO' NOT LIKE 'HeL%O'
    AND 'HELLO' NOT LIKE 'He%%O'
    AND 'HELLO' NOT LIKE 'h%'
    AND 'HELLO' NOT LIKE 'h_LLO'
    AND 'HELLO' NOT LIKE '_eLLO'
) THEN 'T' ELSE 'F' END
FROM (VALUES (1)) t(x);

-- Test ESCAPE NULL specifically
SELECT CASE WHEN ('HELLO' LIKE 'HELLO' ESCAPE NULL) IS NULL THEN 'T' ELSE 'F' END
FROM (VALUES (1)) t(x);
