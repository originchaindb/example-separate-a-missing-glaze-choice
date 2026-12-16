-- Separate a missing glaze choice
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.pots (id TEXT PRIMARY KEY, glaze TEXT, pieces BIGINT);

INSERT INTO unishop.pots VALUES ('Cup', 'Blue', 4), ('Bowl', NULL, 2), ('Plate', 'Clear', 3);

SELECT id, glaze
FROM unishop.pots
ORDER BY id;

SELECT id, pieces
FROM unishop.pots
WHERE glaze IS NULL;
