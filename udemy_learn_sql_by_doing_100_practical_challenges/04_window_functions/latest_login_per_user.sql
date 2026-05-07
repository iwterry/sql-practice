USE sql_challenges;


DROP TABLE IF EXISTS user_logins;

CREATE TABLE user_logins (
  user_id INT,
  login_time DATETIME
);

INSERT INTO user_logins (user_id, login_time) VALUES
(1, '2023-10-10 08:00:00'),
(1, '2023-10-11 09:00:00'),
(2, '2023-10-09 11:00:00'),
(3, '2023-10-05 07:00:00'),
(2, '2023-10-10 14:00:00');

SELECT * FROM user_logins;

-- approach 1
SELECT
	user_id,
	MAX(login_time)
FROM user_logins
GROUP BY user_id;


-- approach 2
SELECT
	user_id,
	login_time
FROM (
	SELECT
		user_id,
		login_time,
		ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY login_time DESC) AS "rank" 
	FROM user_logins
) AS t1
WHERE "rank" = 1;
