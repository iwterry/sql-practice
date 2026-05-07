USE sql_challenges;


DROP TABLE IF EXISTS rides;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  user_id INT,
  user_name VARCHAR(100)
);

CREATE TABLE rides (
  ride_id INT,
  user_id INT,
  ride_status VARCHAR(50),
  ride_date DATE
);

INSERT INTO users VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie');

INSERT INTO rides VALUES
(201, 1, 'Completed', '2024-01-10'),
(202, 1, 'Cancelled', '2024-01-11'),
(203, 1, 'Cancelled', '2024-01-15'),
(204, 2, 'Completed', '2024-01-20'),
(205, 3, 'Cancelled', '2024-01-22');

SELECT * FROM users;
SELECT * FROM rides;

WITH cte1 AS (
	SELECT
		user_id,
		COUNT(*) AS total_rides,
		COUNT(CASE ride_status WHEN 'Cancelled' THEN 1 END) AS cancelled_rides
	FROM rides
	GROUP BY user_id
),
	cte2 AS (
	SELECT
		user_id,
		total_rides,
		cancelled_rides,
		CAST(cancelled_rides AS FLOAT) / total_rides AS cancellation_ratio
	FROM cte1
)
SELECT
	u.user_id,
	u.user_name,
	cte2.total_rides,
	cte2.cancelled_rides,
	FORMAT(cte2.cancellation_ratio, 'F2') AS cancellation_ratio,
	CASE WHEN cte2.cancelled_rides > 0.5 THEN 'Y' ELSE 'N' END AS high_canceller
FROM users AS u
LEFT JOIN cte2
ON u.user_id = cte2.user_id;