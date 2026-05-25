-- Integration test: exists_correlated_with_values
SELECT x FROM (VALUES (2), (5), (8)) s(x) WHERE EXISTS(SELECT * FROM (VALUES (2), (8)) t(y) WHERE x=y);
