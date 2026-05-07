USE sql_challenges;


DROP TABLE IF EXISTS metro_checkins;

CREATE TABLE metro_checkins (
  commuter_id INT,
  checkin_time DATETIME
);

INSERT INTO metro_checkins (commuter_id, checkin_time) VALUES
(1, '2023-07-01 09:00:00'),
(2, '2023-07-01 10:30:00'),
(1, '2023-07-02 08:45:00'),
(3, '2023-07-08 09:20:00'),
(2, '2023-07-08 10:15:00'),
(1, '2023-07-08 11:00:00');

SELECT * FROM metro_checkins;

WITH cte1 AS (
	SELECT
		CAST(checkin_time AS DATE) AS visit_date,
		COUNT(DISTINCT commuter_id) AS daily_commuters
	FROM metro_checkins
	GROUP BY CAST(checkin_time AS DATE)
)
SELECT
	t1.visit_date,
	t1.daily_commuters,
	fORMAT(
		(t2.daily_commuters - t1.daily_commuters) / CAST(t1.daily_commuters AS FLOAT),
		'P2'
	) AS footfall_change_pct
FROM cte1 AS t1
LEFT JOIN cte1 AS t2
ON DATEDIFF(DAY, t1.visit_date, t2.visit_date) = 7;