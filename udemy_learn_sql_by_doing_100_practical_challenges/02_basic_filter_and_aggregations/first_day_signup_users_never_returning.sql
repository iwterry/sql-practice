USE sql_challenges;


DROP TABLE IF EXISTS watch_sessions;
DROP TABLE IF EXISTS trial_users;

CREATE TABLE trial_users (
  user_id INT,
  signup_date DATE,
  region VARCHAR(50)
);

CREATE TABLE watch_sessions (
  user_id INT,
  watch_time DATETIME
);

INSERT INTO trial_users (user_id, signup_date, region) VALUES
(101, '2023-01-01', 'Bangalore'),
(102, '2023-01-03', 'Mumbai'),
(103, '2023-01-03', 'Bangalore'),
(104, '2023-01-04', 'Chennai');

INSERT INTO watch_sessions (user_id, watch_time) VALUES
(101, '2023-01-01 09:01:00'),
(101, '2023-01-02 10:00:00'),
(102, '2023-01-03 09:00:00'),
(103, '2023-01-03 09:01:00'),
(103, '2023-01-03 18:00:00'),
(104, '2023-01-04 08:30:00');

SELECT * FROM trial_users;
SELECT * FROM watch_sessions;

WITH cte1 AS (
	SELECT
		tu.user_id,
		tu.region,
		tu.signup_date,
		MIN(CAST(ws.watch_time AS DATE)) AS first_watch_date,
		MAX(CAST(ws.watch_time AS DATE)) AS last_watch_date
	FROM trial_users AS tu
	INNER JOIN watch_sessions AS ws
	ON tu.user_id = ws.user_id
	GROUP BY tu.user_id, tu.region, TU.signup_date
)
SELECT user_id, region
FROM cte1
WHERE signup_date = first_watch_date AND signup_date = last_watch_date;