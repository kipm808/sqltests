-- NULL in OR logic (three-valued logic)
SELECT CASE WHEN (1=1 OR 1=1) THEN 'T' ELSE 'F' END AS true_or_true;
SELECT CASE WHEN (1=1 OR 1=2) THEN 'T' ELSE 'F' END AS true_or_false;
SELECT CASE WHEN (1=1 OR NULL) THEN 'T' ELSE 'F' END AS true_or_null;
SELECT CASE WHEN (1=2 OR NULL) IS NULL THEN 'T' ELSE 'F' END AS false_or_null;
SELECT CASE WHEN (NULL OR NULL) IS NULL THEN 'T' ELSE 'F' END AS null_or_null;
