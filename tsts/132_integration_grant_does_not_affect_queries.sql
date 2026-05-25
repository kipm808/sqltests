-- Integration test: grant_does_not_affect_queries
GRANT SELECT ON users TO testuser;
SELECT * FROM users;
