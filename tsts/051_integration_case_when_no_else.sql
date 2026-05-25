-- Integration test: case_when_no_else
SELECT item, CASE WHEN price > 75 THEN 'Expensive' END AS category FROM items;
