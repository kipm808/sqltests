-- Integration test: string_func_with_literals
SELECT UPPER('hello') AS test1, CONCAT('foo', 'bar') AS test2 FROM items;
