USE sql_challenges;


DROP TABLE IF EXISTS subscriptions;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  user_id INT,
  full_name VARCHAR(100)
);

CREATE TABLE subscriptions (
	subscription_id INT,
	user_id INT,
	subscribed_on DATE
);

INSERT INTO users (user_id, full_name) VALUES
(1, 'Alice Johnson'),
(2, 'Bob Smith'),
(3, 'Charlie Green');

INSERT INTO subscriptions (subscription_id, user_id, subscribed_on) VALUES
(201, 1, '2024-06-01'),
(202, 1, '2024-06-05'),
(203, 2, '2024-06-07');

SELECT * FROM users;
SELECT * FROM subscriptions;

SELECT
	s.subscription_id,
	u.full_name,
	s.subscribed_on
FROM subscriptions AS s
INNER JOIN users AS u
ON s.user_id = u.user_id;
