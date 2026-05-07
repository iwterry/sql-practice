USE sql_challenges;


DROP TABLE IF EXISTS logins;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  user_id INT,
  full_name VARCHAR(100)
);

CREATE TABLE logins (
  login_id INT,
  user_id INT,
  login_time DATETIME
);

INSERT INTO users (user_id, full_name) VALUES
(1, 'Alice Johnson'),
(2, 'Bob Smith'),
(3, 'Charlie Green'),
(4, 'Daisy Thomas'),
(5, 'Eva Stone');

INSERT INTO logins (login_id, user_id, login_time) VALUES
(101, 1, '2024-06-01 08:45:00'),
(102, 3, '2024-06-02 10:15:00'),
(103, 5, '2024-06-03 09:00:00');


SELECT * FROM logins;
SELECT * FROM users;

SELECT
	u.user_id,
	u.full_name
FROM users AS u
LEFT JOIN logins AS l
ON u.user_id = l.user_id
WHERE l.login_id IS NULL;