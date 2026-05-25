-- Integration test: revoke_does_not_affect_queries
REVOKE DELETE ON users FROM testuser;
DELETE FROM users WHERE id = '1';
