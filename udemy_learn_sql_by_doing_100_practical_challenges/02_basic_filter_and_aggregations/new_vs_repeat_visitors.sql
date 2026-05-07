USE sql_challenges;


DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS user_logins;

CREATE TABLE users (
  user_id INT,
  signup_date DATE
);

CREATE TABLE user_logins (
  user_id INT,
  login_date DATE
);

INSERT INTO users (user_id, signup_date) VALUES
(1, '2024-01-01'),
(2, '2024-01-02'),
(3, '2024-01-02'),
(4, '2024-01-03');

INSERT INTO user_logins (user_id, login_date) VALUES
(1, '2024-01-01'),
(2, '2024-01-02'),
(3, '2024-01-03'),
(4, '2024-01-03'),
(1, '2024-01-03');

SELECT * FROM users;
SELECT * FROM user_logins;

SELECT
	ul.login_date,
	COUNT(CASE WHEN u.signup_date = ul.login_date THEN 1 END) AS new_users,
	COUNT(CASE WHEN ul.login_date > u.signup_date THEN 1 END) AS returning_users	
FROM users AS u
INNER JOIN user_logins AS ul
ON u.user_id = ul.user_id
GROUP BY ul.login_date;