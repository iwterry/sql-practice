USE sql_challenges;

DROP TABLE IF EXISTS booking_table;
DROP TABLE IF EXISTS user_table;

CREATE TABLE user_table (
	"user_id" VARCHAR(3),
	segment VARCHAR(2)
);

CREATE TABLE booking_table (
	booking_id VARCHAR(3),
	booking_date DATE,
	"user_id" VARCHAR(2),
	line_of_business VARCHAR(6)
);

INSERT INTO user_table("user_id", segment)
VALUES
	('u1', 's1'),
	('u2', 's1'),
	('u3', 's1'),
	('u4', 's2'),
	('u5', 's2'),
	('u6', 's3'),
	('u7', 's3'),
	('u8', 's3'),
	('u9', 's3'),
	('u10', 's3');

INSERT INTO booking_table(booking_id, booking_date, "user_id", line_of_business)
VALUES
	('b1', '2022-03-23', 'u1', 'Flight'),
	('b2', '2022-03-27', 'u2', 'Flight'),
	('b3', '2022-03-28', 'u1', 'Hotel'),
	('b4', '2022-03-31', 'u4', 'Flight'),
	('b5', '2022-04-02', 'u1', 'Hotel'),
	('b6', '2022-04-02', 'u2', 'Flight'),
	('b7', '2022-04-06', 'u5', 'Flight'),
	('b8', '2022-04-06', 'u6', 'Hotel'),
	('b9', '2022-04-06', 'u2', 'Flight'),
	('b10', '2022-04-10', 'u1', 'Flight'),
	('b11', '2022-04-12', 'u4', 'Flight'),
	('b12', '2022-04-16', 'u1', 'Flight'),
	('b13', '2022-04-19', 'u2', 'Flight'),
	('b14', '2022-04-20', 'u5', 'Hotel'),
	('b15', '2022-04-22', 'u6', 'Flight'),
	('b16', '2022-04-26', 'u4', 'Hotel'),
	('b17', '2022-04-28', 'u2', 'Hotel'),
	('b18', '2022-04-30', 'u1', 'Hotel'),
	('b19', '2022-05-04', 'u4', 'Hotel'),
	('b20', '2022-05-06', 'u1', 'Flight');

SELECT * FROM user_table;
SELECT * FROM booking_table;

--------------------------Problem #1----------------------------
SELECT
	segment,
	COUNT(DISTINCT ut."user_id") AS total_users,
	COUNT(DISTINCT CASE WHEN DATETRUNC(MONTH, bt.booking_date) = '2022-04-01' AND bt.line_of_business = 'Flight' THEN bt."user_id" END) AS total_users_who_booked_flights_in_april_2022
FROM user_table AS ut
LEFT JOIN booking_table AS bt
ON ut."user_id" = bt."user_id"
GROUP BY ut.segment;

-- --------------------------Problem #2------------------------

-- approach #1
SELECT bt1."user_id"
FROM booking_table AS bt1
LEFT JOIN booking_table AS bt2
ON bt1."user_id" = bt2."user_id" AND bt1.booking_date > bt2.booking_date
WHERE bt2.booking_id IS NULL AND bt1.line_of_business = 'Hotel';

-- approach #2
SELECT "user_id"
FROM (
	SELECT
		*,
		ROW_NUMBER() OVER(PARTITION BY "user_id" ORDER BY booking_date ASC) AS row_num
	FROM booking_table
) AS t1
WHERE row_num = 1 AND line_of_business = 'Hotel';

-- approach #3
SELECT DISTINCT "user_id"
FROM (
	SELECT
		*,
		FIRST_VALUE(line_of_business) OVER(PARTITION BY "user_id" ORDER BY booking_date ASC) AS line_of_business_for_first_booking_for_user
	FROM booking_table
) AS t1
WHERE line_of_business_for_first_booking_for_user = 'Hotel';

------------------------Problem #3-----------------------
SELECT
	"user_id",
	MIN(booking_date) AS first_booking_date,
	MAX(booking_date) AS last_booking_date,
	DATEDIFF(DAY, MIN(booking_date), MAX(booking_date)) AS num_days_between_first_booking_and_last_booking
FROM booking_table
GROUP BY "user_id"


-----------------------Problem #4------------------------
SELECT
	ut.segment,
	COUNT(CASE bt.line_of_business WHEN 'Flight' THEN 1 END) AS total_num_flight_bookings,
	COUNT(CASE bt.line_of_business WHEN 'Hotel' THEN 1 END) AS total_num_hotel_bookings
FROM user_table AS ut
LEFT JOIN booking_table AS bt
ON  ut."user_id" = bt."user_id"
WHERE DATEPART(YEAR, bt.booking_date) = 2022 -- only care about bookings made in the year 2022
GROUP BY ut.segment;