USE sql_challenges;


DROP TABLE IF EXISTS checkins;
DROP TABLE IF EXISTS members;

CREATE TABLE members (
  member_id INT,
  signup_date DATE
);

CREATE TABLE checkins (
  checkin_id INT,
  member_id INT,
  checkin_time DATETIME
);

INSERT INTO members (member_id, signup_date) VALUES
(1, '2025-07-01'),
(2, '2025-07-02'),
(3, '2025-07-06'),
(4, '2025-07-03'),
(5, '2025-07-01');

INSERT INTO checkins (checkin_id, member_id, checkin_time) VALUES
(101, 1, '2025-07-01 09:00:00'),
(102, 1, '2025-07-03 11:00:00'),
(103, 2, '2025-07-10 15:30:00'),
(104, 3, '2025-07-08 08:00:00'),
(105, 4, '2025-07-03 18:00:00'),
(106, 5, '2025-07-20 10:00:00');

SELECT * FROM members;
SELECT * FROM checkins;


WITH cte1 AS (
	SELECT
		member_id,
		MIN(CAST(checkin_time AS DATE)) AS first_checkin_date
	FROM checkins
	GROUP BY member_id
),
	cte2 AS (
	SELECT
		m.member_id,
		m.signup_date,
		cte1.first_checkin_date,
		DATEPART(WEEK, m.signup_date) AS signup_week,
		DATEPART(YEAR, m.signup_date) AS signup_year,
		DATEPART(WEEK, cte1.first_checkin_date) AS first_checkin_week,
		DATEPART(YEAR, cte1.first_checkin_date) AS first_checkin_year
	FROM members AS m
	INNER JOIN cte1
	ON m.member_id = cte1.member_id
)
SELECT
	member_id,
	signup_date,
	first_checkin_date,
	CASE 
		WHEN signup_week = first_checkin_week AND signup_year = first_checkin_year THEN 'new'
		ELSE 'delayed'
	END AS activation_type
FROM cte2;


-- just checking my approach using the examples to learn about the different functions

SELECT
	DATEPART(WEEK, CAST('2026-03-15' AS DATE)),
	DATEPART(WEEK, CAST('2026-03-17' AS DATE)),
	DATEPART(WEEK, CAST('2026-03-21' AS DATE)),
	DATEPART(WEEK, CAST('2026-03-22' AS DATE));

SELECT 
	DATETIMEFROMPARTS(2026, 3, 15, 22, 30, 20, 500),
	CAST(DATETIMEFROMPARTS(2026, 3, 15, 22, 30, 20, 500) AS DATE);

	
SELECT 
	DATETRUNC(WEEK, DATEFROMPARTS(2026, 3, 15)),
	DATETRUNC(WEEK, DATEFROMPARTS(2026, 3, 21)),
	DATETRUNC(WEEK, DATEFROMPARTS(2026, 3, 22));