USE sql_challenges;

DROP TABLE IF EXISTS Trips;
DROP TABLE IF EXISTS Users;

CREATE TABLE Users (
	users_id INT,
	banned VARCHAR(50),
	"role" VARCHAR(50)
);

CREATE TABLE Trips (
	id INT,
	client_id INT,
	driver_id INT,
	city_id INT,
	"status" VARCHAR(50),
	request_at VARCHAR(50)
);



INSERT INTO Users (users_id, banned, "role")
VALUES
	('1', 'No', 'client'),
	('2', 'Yes', 'client'),
	('3', 'No', 'client'),
	('4', 'No', 'client'),
	('10', 'No', 'driver'),
	('11', 'No', 'driver'),
	('12', 'No', 'driver'),
	('13', 'No', 'driver');

INSERT INTO Trips (id, client_id, driver_id, city_id, "status", request_at) 
VALUES
	('1', '1', '10', '1', 'completed', '2013-10-01'),
	('2', '2', '11', '1', 'cancelled_by_driver', '2013-10-01'),
	('3', '3', '12', '6', 'completed', '2013-10-01'),
	('4', '4', '13', '6', 'cancelled_by_client', '2013-10-01'),
	('5', '1', '10', '1', 'completed', '2013-10-02'),
	('6', '2', '11', '6', 'completed', '2013-10-02'),
	('7', '3', '12', '6', 'completed', '2013-10-02'),
	('8', '2', '12', '12', 'completed', '2013-10-03'),
	('9', '3', '10', '12', 'completed', '2013-10-03'),
	('10', '4', '13', '12', 'cancelled_by_driver', '2013-10-03');

SELECT * FROM Users;
SELECT * FROM Trips;

WITH unbanned_clients AS (
	SELECT users_id AS client_id
	FROM Users
	WHERE "role" = 'client' AND banned = 'No'
),
	unbanned_drivers AS (
	SELECT users_id AS driver_id
	FROM Users
	WHERE "role" = 'driver' AND banned = 'No'
)
SELECT
	t.request_at,
	COUNT(CASE WHEN t."status" IN ('cancelled_by_client', 'cancelled_by_driver') THEN 1 END) AS num_of_cancelled_trips,
	COUNT(*) AS num_of_total_trips,
	(COUNT(CASE WHEN t."status" IN ('cancelled_by_client', 'cancelled_by_driver') THEN 1 END) * 100.0) / COUNT(*) AS cancellation_percent 
FROM Trips AS t
INNER JOIN  unbanned_clients AS	c
ON t.client_id = c.client_id
INNER JOIN unbanned_drivers AS d
ON  t.driver_id = d.driver_id
GROUP BY t.request_at