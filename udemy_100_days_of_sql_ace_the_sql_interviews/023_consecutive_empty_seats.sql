USE sql_challenges;

DROP TABLE IF EXISTS bms;

CREATE TABLE bms (
	seat_no INT ,
	is_empty VARCHAR(10)
);

INSERT INTO bms(seat_no, is_empty)
VALUES
	(1,'N'),
	(2,'Y'),
	(3,'N'),
	(4,'Y'),
	(5,'Y'),
	(6,'Y'),
	(7,'N'),
	(8,'Y'),
	(9,'Y'),
	(10,'Y'),
	(11,'Y'),
	(12,'N'),
	(13,'Y'),
	(14,'Y');

SELECT * FROM bms;

-- approach #1
WITH cte1 AS (
	SELECT
		seat_no,
		is_empty,
		SUM(CASE is_empty WHEN 'Y' THEN 1 ELSE NULL END) OVER(ORDER BY seat_no ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS rolling_sum,
		ROW_NUMBER() OVER(ORDER BY seat_no) AS row_num
	FROM bms
),
	cte2 AS (
	SELECT
		*,
		row_num - rolling_sum AS group_num
	FROM cte1
	WHERE is_empty = 'Y'
),
	cte3 AS (
	SELECT
		group_num
	FROM cte2
	GROUP BY group_num
	HAVING COUNT(*) >= 3
)
SELECT cte2.row_num 
FROM cte2
INNER JOIN cte3
ON cte2.group_num = cte3.group_num;


-- approach #2
SELECT seat_no
FROM (
	SELECT
		seat_no,
		LAG(is_empty, 2, NULL) OVER(ORDER BY seat_no) AS is_empty_two_seats_before_current,
		LAG(is_empty, 1, NULL) OVER(ORDER BY seat_no) AS is_empty_one_seat_before_current,
		is_empty AS is_empty_current,
		LEAD(is_empty, 1, NULL) OVER(ORDER BY seat_no) AS is_empty_one_seat_after_current,
		LEAD(is_empty, 2, NULL) OVER(ORDER BY seat_no) AS is_empty_two_seats_after_current
	FROM bms
) AS t1
WHERE 
	(is_empty_two_seats_before_current = 'Y' AND is_empty_one_seat_before_current = 'Y' AND is_empty_current = 'Y') OR
	(is_empty_one_seat_before_current = 'Y' AND is_empty_current = 'Y' AND is_empty_one_seat_after_current = 'Y') OR
	(is_empty_current = 'Y' AND is_empty_one_seat_after_current = 'Y' AND is_empty_two_seats_after_current = 'Y');


-- approach #3
SELECT seat_no
FROM (
	SELECT
		seat_no,
		is_empty,
		COUNT(CASE is_empty WHEN 'Y' THEN 1 END) OVER(ORDER BY seat_no ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS num_seats_empty_in_window1,
		COUNT(CASE is_empty WHEN 'Y' THEN 1 END) OVER(ORDER BY seat_no ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) AS num_seats_empty_in_window2,
		COUNT(CASE is_empty WHEN 'Y' THEN 1 END) OVER(ORDER BY seat_no ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) AS num_seats_empty_in_window3
	FROM bms
) AS t1
WHERE num_seats_empty_in_window1 = 3 OR num_seats_empty_in_window2 = 3 OR num_seats_empty_in_window3 = 3;