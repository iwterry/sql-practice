USE sql_challenges;


DROP TABLE IF EXISTS vehicle_trips;

CREATE TABLE vehicle_trips (
  trip_id INT,
  vehicle_id INT,
  fuel_efficiency FLOAT
);

INSERT INTO vehicle_trips (trip_id, vehicle_id, fuel_efficiency) VALUES
(1, 101, 10.0),
(2, 101, 14.0),
(3, 101, 15.0),
(4, 102, 18.0),
(5, 102, 12.0),
(6, 102, 19.0),
(7, 103, 22.0),
(8, 103, 21.5),
(9, 103, 5.0),
(10, 104, 16.0),
(11, 104, 16.5),
(12, 104, 17.0),
(13, 104, 11.0),
(14, 105, 12.0),
(15, 105, 12.5),
(16, 105, 13.0),
(17, 105, 8.5),
(18, 106, 25.0),
(19, 106, 26.0),
(20, 106, 24.0),
(21, 106, 23.0),
(22, 107, 9.0),
(23, 107, 18.0),
(24, 107, 13.5),
(25, 107, 6.0),
(26, 105, 6.0);

SELECT * FROM vehicle_trips;

-- approach #1
SELECT
	trip_id,
	vehicle_id,
	fuel_efficiency,
	FORMAT(avg_efficiency, 'F2') AS avg_efficiency
FROM (
	SELECT
		trip_id,
		vehicle_id,
		fuel_efficiency,
		AVG(fuel_efficiency) OVER(PARTITION BY vehicle_id) AS avg_efficiency
	FROM vehicle_trips
) AS t1
WHERE fuel_efficiency < (0.7 * avg_efficiency);

-- approach #2
SELECT
	t2.trip_id,
	t2.vehicle_id,
	t2.fuel_efficiency,
	FORMAT(t1.avg_efficiency, 'F2') AS avg_efficiency
FROM (
	SELECT
		vehicle_id,
		AVG(fuel_efficiency) AS avg_efficiency
	FROM vehicle_trips
	GROUP BY vehicle_id
) AS t1
INNER JOIN  (
	SELECT
		trip_id,
		vehicle_id,
		fuel_efficiency
	FROM vehicle_trips
) AS t2
ON t1.vehicle_id = t2.vehicle_id
WHERE fuel_efficiency < (0.7 * avg_efficiency);