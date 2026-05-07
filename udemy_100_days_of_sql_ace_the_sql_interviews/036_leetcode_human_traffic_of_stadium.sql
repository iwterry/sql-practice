USE sql_challenges;

DROP TABLE IF EXISTS stadium;

CREATE TABLE stadium (
	id INT,
	visit_date DATE,
	no_of_people INT
);

INSERT INTO stadium(id, visit_date, no_of_people)
VALUES
	(1, '2017-07-01', 10),
	(2, '2017-07-02', 109),
	(3, '2017-07-03', 150),
	(4, '2017-07-04', 99),
	(5, '2017-07-05', 145),
	(6, '2017-07-06', 1455),
	(7, '2017-07-07', 199),
	(8, '2017-07-08', 188);

SELECT * FROM stadium;

-- approach #1
WITH cte1 AS (
	SELECT
		*,
		SUM(
			CASE
				WHEN no_of_people >= 100 AND previous_day_no_of_people >= 100 THEN 0
				ELSE 1
			END
		) OVER(ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS group_num
	FROM (
		SELECT
			*,
			LAG(no_of_people, 1, 0) OVER(ORDER BY id) AS previous_day_no_of_people
		FROM stadium
	) AS t1
)
SELECT
	id,
	visit_date,
	no_of_people
FROM (
	SELECT
		*,
		COUNT(*) OVER(PARTITION BY group_num) AS no_of_people_in_group
	FROM cte1
) AS t1
WHERE no_of_people_in_group >= 3;



-- approach #2
WITH cte1 AS (
	SELECT
		*,
		id - ROW_NUMBER() OVER(ORDER BY id) AS group_num
	FROM stadium
	WHERE no_of_people >= 100
)
SELECT
	id,
	visit_date,
	no_of_people
FROM cte1
INNER JOIN (
	SELECT group_num
	FROM cte1
	GROUP BY group_num
	HAVING COUNT(*) >= 3
) AS t1
ON cte1.group_num = t1.group_num;