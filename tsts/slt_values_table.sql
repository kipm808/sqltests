-- VALUES table constructor
SELECT * FROM (VALUES (1, 'a'), (2, 'b'), (3, 'c')) AS t(id, letter);
SELECT id, letter FROM (VALUES (1, 'x'), (2, 'y')) AS t(id, letter) WHERE id = 1;
