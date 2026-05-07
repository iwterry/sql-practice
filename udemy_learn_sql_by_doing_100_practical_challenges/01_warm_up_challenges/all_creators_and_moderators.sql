USE sql_challenges;


DROP TABLE IF EXISTS moderators;
DROP TABLE IF EXISTS creators;

CREATE TABLE creators (
  creator_id INT,
  name VARCHAR(100)
);

CREATE TABLE moderators (
  moderator_id INT,
  name VARCHAR(100)
);

INSERT INTO creators (creator_id, name) VALUES
(1, 'Alice Johnson'),
(2, 'Bob Smith');

INSERT INTO moderators (moderator_id, name) VALUES
(10, 'Charlie Green'),
(11, 'Eva Stone');

SELECT * FROM creators;
SELECT * FROM moderators;

SELECT name, 'creator' AS "role" FROM creators
UNION ALL
SELECT name, 'moderator' FROM moderators;