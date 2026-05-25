-- Integration test: create_table_with_varbinary_column
CREATE TABLE documents (id INT, content VARBINARY(8000), signature BINARY(256));
