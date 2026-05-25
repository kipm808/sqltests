-- Integration test: rollback_to_savepoint_returns_done
SAVEPOINT sp1;
ROLLBACK TO SAVEPOINT sp1;
