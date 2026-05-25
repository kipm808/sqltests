-- Integration test: string_func_concat_multiple_args
SELECT CONCAT(first, ' ', middle, '. ', last) AS name FROM users;
