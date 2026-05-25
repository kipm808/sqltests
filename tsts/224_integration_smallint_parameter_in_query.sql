-- Integration test: smallint_parameter_in_query
SELECT * FROM scores WHERE score > @MinScore;
