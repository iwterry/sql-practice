USE sql_challenges;


DROP TABLE IF EXISTS user_logins;

CREATE TABLE user_logins (
  user_id INT,
  login_time DATETIME,
  city VARCHAR(100)
);

INSERT INTO user_logins (user_id, login_time, city) VALUES
(1, '2024-06-01 08:00:00', 'Delhi'),
(1, '2024-06-01 19:00:00', 'Mumbai'),
(2, '2024-06-01 10:00:00', 'Delhi'),
(3, '2024-06-01 11:00:00', 'Bangalore'),
(3, '2024-06-02 09:00:00', 'Bangalore');

SELECT * FROM user_logins;

SELECT
	user_id,
	CAST(login_time AS DATE) AS login_date
FROM user_logins
GROUP BY user_id, CAST(login_time AS DATE) 
HAVING COUNT(DISTINCT city) > 1