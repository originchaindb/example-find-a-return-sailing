-- Find a return sailing
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.sailings (id TEXT PRIMARY KEY, port TEXT, next_port TEXT);

INSERT INTO unishop.sailings VALUES ('F1', 'Bay', 'Cove'), ('F2', 'Cove', 'Bay'), ('F3', 'Bay', 'Pier');

SELECT port, next_port
FROM unishop.sailings
WHERE id = 'F1';

SELECT a.id, b.id
FROM unishop.sailings a
JOIN unishop.sailings b ON a.next_port = b.port
WHERE a.port = b.next_port
AND a.id = 'F1';
