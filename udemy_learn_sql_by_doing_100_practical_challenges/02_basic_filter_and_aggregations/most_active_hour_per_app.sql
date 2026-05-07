USE sql_challenges;


DROP TABLE IF EXISTS app_sessions;

CREATE TABLE app_sessions (
  session_id INT,
  user_id INT,
  app_name VARCHAR(50),
  session_start DATETIME
);

INSERT INTO app_sessions VALUES
(1, 1001, 'Netflix', '2024-07-01 08:21:12'),
(2, 1002, 'Prime', '2024-07-01 20:15:30'),
(3, 1003, 'Netflix', '2024-07-01 08:35:42'),
(4, 1001, 'Prime', '2024-07-01 22:00:00'),
(5, 1004, 'Netflix', '2024-07-01 22:25:15'),
(6, 1005, 'Prime', '2024-07-01 20:55:05'),
(7, 1006, 'Netflix', '2024-07-01 22:45:33');

SELECT * FROM app_sessions;

WITH cte1 AS (
	SELECT
		app_name,
		DATEPART(HOUR, session_start) AS active_hour,
		COUNT(*) AS session_count,
		DENSE_RANK() OVER(PARTITION BY app_name ORDER BY COUNT(*) DESC) AS "rank"
	FROM app_sessions
	GROUP BY app_name, DATEPART(HOUR, session_start)
)
SELECT
	app_name,
	active_hour,
	session_count
FROM cte1
WHERE "rank" = 1;
