-- Integration test: real_parameter_in_query
SELECT * FROM readings WHERE value = @Target;
