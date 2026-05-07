USE sql_challenges;


DROP TABLE IF EXISTS user_logins;

CREATE TABLE user_logins (
  user_id INT,
  login_date DATE
);

INSERT INTO user_logins VALUES
(1, '2024-01-01'),
(1, '2024-01-02'),
(1, '2024-01-03'),
(1, '2024-01-05'),
(1, '2024-01-06'),
(2, '2024-02-10'),
(2, '2024-02-12');

SELECT * FROM user_logins;

WITH cte1 AS (
	SELECT 
		user_id,
		login_date,
		ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY login_date) AS row_num
	FROM user_logins
),
	cte2 AS (
	SELECT
		user_id,
		login_date,
		DATEADD(DAY, -1 * row_num, login_date) AS date_grouping_id
	FROM cte1
)
SELECT
	user_id,
	start_date,
	end_date
FROM (
	SELECT
		user_id,
		date_grouping_id,
		MIN(login_date) AS start_date,
		MAX(login_date) AS end_date
	FROM cte2
	GROUP BY user_id, date_grouping_id
) AS t1;