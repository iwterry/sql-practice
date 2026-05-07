USE sql_challenges;

DROP TABLE IF EXISTS drivers;

CREATE TABLE drivers (
	id VARCHAR(10),
	start_time TIME,
	end_time TIME,
	start_loc VARCHAR(10),
	end_loc VARCHAR(10)
);

INSERT INTO drivers(id, start_time, end_time, start_loc, end_loc)
VALUES
	('dri_1', '09:00', '09:30', 'a', 'b'),
	('dri_1', '09:30', '10:30', 'b', 'c'),
	('dri_1', '11:00', '11:30', 'd', 'e'),

	('dri_1', '12:00', '12:30', 'f', 'g'),
	('dri_1', '13:30', '14:30', 'c', 'h'),

	('dri_2', '12:15', '12:30', 'f', 'g'),
	('dri_2', '13:30', '14:30', 'c', 'h');

SELECT * FROM drivers;

-- approach #1
WITH cte1 AS (
	SELECT
		*,
		LEAD(start_loc, 1, NULL) OVER(PARTITION BY id ORDER BY start_time ASC) AS next_start_loc
	FROM drivers
)
SELECT
	id,
	COUNT(*) AS total_rides,
	COUNT(CASE WHEN next_start_loc = end_loc THEN 1 END) AS profit_rides
FROM cte1
GROUP BY id;


-- approach #2
WITH cte1 AS (
	SELECT
		*,
		ROW_NUMBER() OVER(PARTITION BY id ORDER BY start_time ASC) AS row_num
	FROM drivers
)
SELECT
	c1.id,
	COUNT(*) AS total_rides,
	COUNT(c2.id) AS profit_rides
FROM cte1 AS c1
LEFT JOIN cte1 AS c2
ON c1.id = c2.id AND c1.row_num = c2.row_num - 1 AND c1.end_loc = c2.start_loc
GROUP BY c1.id;