-- Integration test: subquery_nested_filtering
SELECT * FROM transactions WHERE account_id IN (SELECT id FROM accounts WHERE type = 'savings');
