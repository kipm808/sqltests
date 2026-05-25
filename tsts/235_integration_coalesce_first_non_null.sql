-- Integration test: coalesce_first_non_null
SELECT id, COALESCE(email, phone, 'no contact') AS contact FROM users;
