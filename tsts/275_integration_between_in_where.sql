-- Integration test: between_in_where
SELECT v FROM nums WHERE CAST(v AS INT) BETWEEN 7 AND 12;
