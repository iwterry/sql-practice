USE sql_challenges;


DROP TABLE IF EXISTS purchases;
DROP TABLE IF EXISTS followers;
DROP TABLE IF EXISTS influencers;

CREATE TABLE influencers (
  influencer_id INT,
  name VARCHAR(100)
);

CREATE TABLE followers (
  user_id INT,
  follows INT
);

CREATE TABLE purchases (
  purchase_id INT,
  user_id INT,
  amount INT
);

INSERT INTO influencers (influencer_id, name) VALUES
(1, 'Alice'),
(2, 'Bob');

INSERT INTO followers (user_id, follows) VALUES
(101, 1),
(102, 1),
(103, 2),
(104, 2);

INSERT INTO purchases (purchase_id, user_id, amount) VALUES
(201, 101, 400),
(202, 102, 700),
(203, 103, 300),
(204, 104, 100);

SELECT * FROM influencers;
SELECT * FROM purchases;
SELECT * FROM followers;


SELECT
	f.follows AS influencer_id,
	SUM(p.amount) AS total_earnings
FROM followers AS f
INNER JOIN purchases AS p
ON f.user_id = p.user_id
GROUP BY f.follows
HAVING SUM(p.amount) >= 1000
ORDER BY 2 DESC, 1;
