USE sql_challenges;

DROP TABLE IF EXISTS movie;

CREATE TABLE movie (
	seat VARCHAR(50),
	occupancy INT
);

INSERT INTO movie(seat, occupancy)
VALUES
	('a1', 1),
	('a2', 1),
	('a3', 0),
	('a4', 0),
	('a5', 0),
	('a6', 0),
	('a7', 1),
	('a8', 1),
	('a9', 0),
	('a10', 0),

	('b1', 0),
	('b2', 0),
	('b3', 0),
	('b4', 1),
	('b5', 1),
	('b6', 1),
	('b7', 1),
	('b8', 0),
	('b9', 0),
	('b10', 0),

	('c1', 0),
	('c2', 1),
	('c3', 0),
	('c4', 1),
	('c5', 1),
	('c6', 0),
	('c7', 1),
	('c8', 0),
	('c9', 0),
	('c10', 1);

SELECT * FROM movie;

-- approach #1
WITH cte1 AS (
	SELECT
		*,
		LAG(occupancy, 1, NULL) OVER(PARTITION BY row_id ORDER BY seat_number ASC) AS occupancy_in_previous_seat_number_in_same_row
	FROM (
		SELECT
			*,
			LEFT(seat, 1) AS row_id,
			CAST(SUBSTRING(seat, 2) AS INT) AS seat_number
		FROM movie
	) AS t1
)
SELECT
	seat,
	row_id,
	seat_number,
	occupancy
FROM (
	SELECT 
		*,
		COUNT(*) OVER(PARTITION BY group_id) AS num_rows_in_group
	FROM (
		SELECT
			*,
			CONCAT(
				row_id,
				SUM(
					CASE
						WHEN occupancy = 0 AND occupancy_in_previous_seat_number_in_same_row = 0 THEN 0
						ELSE 1
					END
				) OVER(PARTITION BY row_id ORDER BY seat_number ASC)
			) AS group_id
		FROM cte1
	) AS t1
) AS t2
WHERE num_rows_in_group >= 4;


-- approach #2
WITH cte1 AS (
	SELECT
		*,
		CONCAT(
			row_id, 
			seat_number - ROW_NUMBER() OVER(PARTITION BY row_id ORDER BY seat_number ASC)
		) AS group_id
	FROM (
		SELECT
			*,
			LEFT(seat, 1) AS row_id,
			CAST(SUBSTRING(seat, 2) AS INT) AS seat_number
		FROM movie
	) AS t1
	WHERE occupancy = 0
)
SELECT
	seat,
	row_id,
	seat_number,
	occupancy
FROM cte1
WHERE group_id IN (
	SELECT group_id
	FROM cte1
	GROUP BY group_id
	HAVING COUNT(*) >= 4
);