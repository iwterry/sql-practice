USE sql_challenges;


DROP TABLE IF EXISTS user_logins;

CREATE TABLE user_logins (
  user_id INT,
  login_date DATE
);

INSERT INTO user_logins (user_id, login_date) VALUES
(101, '2023-01-01'),
(101, '2023-01-05'),
(101, '2023-01-10'),
(102, '2023-01-02'),
(102, '2023-01-03'),
(103, '2023-01-04');

SELECT * FROM user_logins;

SELECT
	user_id,
	login_date,
	DATEDIFF(DAY, login_date, next_login_date) as days_to_next_login
FROM (
	SELECT
		user_id,
		login_date,
		LEAD(login_date, 1, NULL) OVER(PARTITION BY user_id ORDER BY login_date) AS next_login_date
	FROM user_logins
) AS t1;
