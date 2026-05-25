-- Minimal test022 cases to isolate failure
SELECT CASE WHEN (1=1
    AND 'HELLO' LIKE 'HELLO'
    AND 'HELLO' NOT LIKE '______'
    AND '100%' LIKE '100b%' ESCAPE 'b'
    AND 'b' LIKE 'bb' ESCAPE 'b'
    AND ('HELLO' LIKE NULL) IS NULL
) THEN 'T' ELSE 'F' END
FROM (VALUES (1)) t(x);
