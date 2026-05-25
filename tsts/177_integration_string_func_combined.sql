-- Integration test: string_func_combined
SELECT UPPER(firstname) AS upper_first, LOWER(lastname) AS lower_last, CONCAT(firstname, ' ', lastname) AS fullname FROM employees;
