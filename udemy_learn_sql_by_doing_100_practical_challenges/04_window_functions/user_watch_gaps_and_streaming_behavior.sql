USE sql_challenges;


DROP TABLE IF EXISTS movie_watches;

CREATE TABLE movie_watches (
  user_id INT,
  watch_date DATE
);

INSERT INTO movie_watches (user_id, watch_date) VALUES
(101, '2023-01-01'),
(101, '2023-01-05'),
(101, '2023-01-10'),
(102, '2023-01-02'),
(102, '2023-01-03'),
(103, '2023-01-04'),
(101, '2023-01-20');

SELECT * FROM movie_watches;

WITH cte1 AS (
	SELECT
		user_id,
		watch_date,
		LAG(watch_date, 1, NULL) OVER(PARTITION BY user_id ORDER BY watch_date) AS last_watch_date,
		LEAD(watch_date, 1, NULL) OVER(PARTITION BY user_id ORDER BY watch_date) AS next_watch_date
	FROM movie_watches
),
cte2 AS (
	SELECT
		user_id,
		watch_date,
		DATEDIFF(DAY,last_watch_date, watch_date) AS days_since_next_watch,
		DATEDIFF(DAY, watch_date, next_watch_date) AS days_to_next_watch
	FROM cte1
)
SELECT
	user_id,
	watch_date,
	days_since_next_watch,
	days_to_next_watch,
	CASE
		WHEN days_to_next_watch <= 7 THEN 'Binge'
		WHEN days_to_next_watch > 7 THEN 'Sporadic'
		ELSE 'Final'
	END AS session_type
FROM cte2