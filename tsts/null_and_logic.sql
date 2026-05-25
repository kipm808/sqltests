-- NULL in AND logic (three-valued logic)
SELECT CASE WHEN (1=1 AND 1=1) THEN 'T' ELSE 'F' END AS true_and_true;
SELECT CASE WHEN (1=1 AND 1=2) THEN 'T' ELSE 'F' END AS true_and_false;
SELECT CASE WHEN (1=1 AND NULL) IS NULL THEN 'T' ELSE 'F' END AS true_and_null;
SELECT CASE WHEN (1=2 AND NULL) THEN 'T' ELSE 'F' END AS false_and_null;
SELECT CASE WHEN (NULL AND NULL) IS NULL THEN 'T' ELSE 'F' END AS null_and_null;
