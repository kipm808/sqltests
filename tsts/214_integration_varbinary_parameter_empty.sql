-- Integration test: varbinary_parameter_empty
SELECT * FROM blobs WHERE content = @Content;
