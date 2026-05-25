-- Integration test: transaction_workflow_all_changes_persist
BEGIN TRANSACTION;
UPDATE accounts SET balance = '200' WHERE id = '1';
COMMIT;
SELECT * FROM accounts;
