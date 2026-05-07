USE sql_challenges;


DROP TABLE IF EXISTS museum_visits;

CREATE TABLE museum_visits (
  user_id INT,
  visit_date DATE
);

INSERT INTO museum_visits (user_id, visit_date) VALUES
(101, '2023-01-01'),
(102, '2023-01-01'),
(103, '2023-01-02'),
(101, '2023-01-02'),
(104, '2023-01-02'),
(105, '2023-01-03'),
(102, '2023-01-03'),
(105, '2023-01-04'),
(103, '2023-01-04'),
(106, '2023-01-07');

SELECT * FROM museum_visits;

-- approach #1
WITH cte1 AS (
	SELECT
		visit_date,
		COUNT(DISTINCT user_id) AS daily_uniques
	FROM museum_visits
	GROUP BY visit_date
)
SELECT
	visit_date,
	daily_uniques,
	(
		SELECT FORMAT(AVG(CAST(daily_uniques AS FLOAT)), 'F2')
		FROM cte1 
		WHERE visit_date BETWEEN DATEADD(DAY, -6, t1.visit_date) AND t1.visit_date
	) AS rolling_avg_7d
FROM cte1 AS t1;


-- approach #2
WITH cte1 AS (
	SELECT
		visit_date,
		COUNT(DISTINCT user_id) AS daily_uniques
	FROM museum_visits
	GROUP BY visit_date
),
	cte2 AS (
	SELECT
		t1.visit_date,
		t1.daily_uniques,
		t1.visit_date AS past_to_curr_visit_dates,
		t2.daily_uniques AS past_to_curr_daily_uniques
	FROM cte1 AS t1
	INNER JOIN (
		SELECT
			visit_date,
			daily_uniques
		FROM cte1
	) AS t2
	ON t2.visit_date BETWEEN DATEADD(DAY, -6, t1.visit_date) AND t1.visit_date
)
SELECT
	visit_date,
	daily_uniques,
	FORMAT(AVG(CAST(past_to_curr_daily_uniques AS FLOAT)), 'F2') AS rolling_avg_7d
FROM cte2
GROUP BY visit_date, daily_uniques;


-- approach #3
WITH cte1 AS (
	SELECT
		visit_date,
		COUNT(DISTINCT user_id) AS daily_uniques
	FROM museum_visits
	GROUP BY visit_date
)
SELECT
	t1.visit_date,
	t1.daily_uniques,
	FORMAT(
		AVG(
			CASE 
				WHEN t2.visit_date BETWEEN DATEADD(DAY, -6, t1.visit_date) AND t1.visit_date THEN CAST(t2.daily_uniques AS FLOAT)
			END
		),
		'F2'
	) AS rolling_avg_7d
FROM cte1 AS t1
CROSS JOIN cte1 AS t2
GROUP BY t1.visit_date, t1.daily_uniques;


-- approach #4: using window functions
WITH cte1 AS (
	SELECT
		visit_date,
		COUNT(DISTINCT user_id) AS daily_uniques
	FROM museum_visits
	GROUP BY visit_date
)
SELECT 
	visit_date,
	daily_uniques,
	FORMAT(
		AVG(CAST(daily_uniques AS FLOAT)) OVER(ORDER BY visit_date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW), 
		'F2'
	) AS rolling_avg_7d
FROM cte1;