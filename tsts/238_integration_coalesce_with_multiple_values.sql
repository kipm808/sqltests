-- Integration test: coalesce_with_multiple_values
SELECT id, COALESCE(primary, secondary, tertiary) AS email FROM contacts;
