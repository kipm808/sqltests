-- Integration test: exists_with_or_condition
SELECT x FROM (VALUES (1), (2), (5)) s(x) WHERE EXISTS(SELECT * FROM (VALUES (2)) t(y) WHERE x=y) OR x<2;
