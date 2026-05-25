-- Integration test: order_by_with_select_alias
SELECT a AS b FROM (VALUES (3), (1), (2)) t(a) ORDER BY b;
