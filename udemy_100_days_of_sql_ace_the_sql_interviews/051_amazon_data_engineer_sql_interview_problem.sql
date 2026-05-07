USE sql_challenges;

DROP TABLE IF EXISTS hall_events;

CREATE TABLE hall_events (
	hall_id INT,
	"start_date" DATE,
	end_date DATE
);

INSERT INTO hall_events(hall_id, "start_date", end_date)
VALUES
	(1,'2023-01-13','2023-01-14'),
	(1,'2023-01-14','2023-01-17'),
	(1,'2023-01-15','2023-01-17'),
	(1,'2023-01-18','2023-01-25'),
	(2,'2022-12-09','2022-12-23'),
	(2,'2022-12-13','2022-12-17'),
	(3,'2022-12-01','2023-01-30');

SELECT * FROM hall_events;

-- approach #1
WITH cte1 AS (
	SELECT
		*,
		ROW_NUMBER() OVER(ORDER BY hall_id, "start_date" ASC, end_date ASC) AS row_num
	FROM hall_events
),
cte2 AS (
	SELECT
		*,
		1 AS group_num
	FROM cte1
	WHERE row_num = 1

	UNION ALL

	SELECT
		c1.hall_id,
		c1."start_date",
		c1.end_date,
		c1.row_num,
		CASE
			WHEN c1.hall_id = c2.hall_id AND (c1."start_date" BETWEEN c2."start_date" AND c2.end_date) THEN group_num 
			ELSE group_num + 1
		END
	FROM cte1 AS c1
	INNER JOIN cte2 AS c2
	ON c2.row_num + 1 = c1.row_num
)
SELECT
	hall_id,
	MIN("start_date") AS "start_date",
	MAX(end_date) AS end_date
FROM cte2
GROUP BY group_num, hall_id;


-- approach #2
WITH cte1 AS (
	SELECT
		*,
		ROW_NUMBER() OVER(ORDER BY hall_id, "start_date" ASC, end_date ASC) AS row_num
	FROM hall_events
),
cte2 AS (
	SELECT
		c2.hall_id,
		c2."start_date",
		c2.end_date,
		c2.row_num,
		CASE
			WHEN c1.hall_id = c2.hall_id AND (c2."start_date" BETWEEN c1."start_date" AND c1.end_date) THEN 0
			ELSE 1
		END AS is_overlapping_within_same_hall
	FROM cte1 AS c1
	INNER JOIN cte1 AS c2
	ON c1.row_num + 1 = c2.row_num
),
cte3 AS (
	SELECT hall_id, "start_date", end_date, row_num, 0 AS is_overlapping_within_same_hall FROM cte1 WHERE row_num = 1
	UNION ALL
	SELECT * FROM cte2
),
cte4 AS (
	SELECT
		*,
		SUM(is_overlapping_within_same_hall) OVER(ORDER BY row_num ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS group_num
	FROM cte3
)
SELECT
	hall_id,
	MIN("start_date") AS "start_date",
	MAX(end_date) AS end_date
FROM cte4
GROUP BY group_num, hall_id;