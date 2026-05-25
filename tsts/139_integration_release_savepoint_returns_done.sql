-- Integration test: release_savepoint_returns_done
SAVEPOINT sp1;
RELEASE SAVEPOINT sp1;
