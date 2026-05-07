USE sql_challenges;


DROP TABLE IF EXISTS fare_history;
DROP TABLE IF EXISTS rides;

CREATE TABLE rides (
  ride_id INT,
  route_id INT,
  ride_time DATE
);

CREATE TABLE fare_history (
  route_id INT,
  fare DECIMAL(10,2),
  effective_date DATE
);

INSERT INTO rides VALUES
(501, 101, '2023-11-10'),
(502, 102, '2023-11-12'),
(503, 101, '2023-11-20'),
(504, 103, '2023-11-18');

INSERT INTO fare_history VALUES
(101, 500.00, '2023-11-01'),
(101, 450.00, '2023-11-15'),
(102, 300.00, '2023-11-01'),
(103, 200.00, '2023-11-01'),
(103, 180.00, '2023-11-17');

SELECT * FROM rides;
SELECT * FROM fare_history;


------------------------------- first approach ----------------------------
WITH cte1 AS (
	SELECT
		r.ride_id,
		r.route_id,
		r.ride_time,
		fh.effective_date,
		fh.fare,
		DATEDIFF(DAY, fh.effective_date, r.ride_time) AS num_days
	FROM rides AS r
	INNER JOIN fare_history AS fh
	ON r.route_id = fh.route_id
),
	cte2 AS (
	SELECT
		ride_id,
		route_id,
		ride_time,
		fare,
		ROW_NUMBER() OVER(PARTITION BY ride_id ORDER BY num_days) AS "rank"
		-- the above is equivalent to ROW_NUMBER() OVER(PARTITION BY ride_id ORDER BY effective_date DESC) AS "rank"
	FROM cte1
	WHERE num_days >= 0 -- equivalent to effective_date <= ride_time
)
SELECT
	ride_id,
	route_id,
	ride_time,
	fare
FROM cte2
WHERE "rank" = 1;



------------------------ second approach ------------------------- 
WITH cte1 AS (
	SELECT
		r.ride_id,
		r.route_id,
		r.ride_time,
		fh.effective_date,
		fh.fare,
		LEAD(fh.effective_date, 1) OVER(PARTITION BY r.ride_id ORDER BY fh.effective_date) AS no_longer_valid_date
	FROM rides AS r
	INNER JOIN fare_history AS fh
	ON r.route_id = fh.route_id
)
SELECT
	ride_id,
	route_id,
	ride_time,
	fare
FROM cte1
WHERE ride_time >= effective_date AND (ride_time < no_longer_valid_date OR no_longer_valid_date IS NULL);