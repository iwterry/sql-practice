USE sql_challenges;


DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS listings;

CREATE TABLE listings (
  listing_id INT,
  room_name VARCHAR(100),
  room_type VARCHAR(50)
);

CREATE TABLE bookings (
  booking_id INT,
  listing_id INT,
  booking_date DATE
);

INSERT INTO listings (listing_id, room_name, room_type) VALUES
(201, 'Cozy Apartment', 'Entire Home'),
(202, 'Lakeview Studio', 'Deluxe Suite'),
(203, 'Shared Bunkhouse', 'Shared Room'),
(204, 'Downtown Flat', 'Entire Home'),
(205, 'Rooftop Suite', 'Deluxe Suite'),
(206, 'Hostel Dorm', 'Shared Room');

INSERT INTO bookings (booking_id, listing_id, booking_date) VALUES
(9001, 201, '2023-12-01'),
(9002, 204, '2023-12-02'),
(9003, 205, '2023-12-03');

SELECT * FROM bookings;
SELECT * FROM listings;


 --------------------------- approach #1 ----------------------
SELECT
	l.room_type,
	MIN(l.room_name) AS example_listing, -- MAX(l.room_name) could have been used instead; it does not matter
	COUNT(*) AS total_listings
FROM listings AS l
LEFT JOIN bookings AS b
ON L.listing_id = b.listing_id
GROUP BY l.room_type
HAVING COUNT(b.listing_id) = 0


------------------------------ approach #2 -------------------------
WITH cte1 AS (
	SELECT
		l.room_type,
		COUNT(*) AS total_listings
	FROM listings AS l
	LEFT JOIN bookings AS b
	ON L.listing_id = b.listing_id
	GROUP BY l.room_type
	HAVING COUNT(b.listing_id) = 0
),
	cte2 AS (
	SELECT
		room_type,
		room_name AS exampe_listing
	FROM (
		SELECT
			room_type,
			room_name,
			ROW_NUMBER() OVER(PARTITION BY room_type ORDER BY room_name ASC) AS "row_number"
		FROM listings
	) AS t1
	WHERE "row_number" = 1
)
SELECT
	cte1.room_type,
	cte2.exampe_listing,
	cte1.total_listings
FROM cte1 INNER JOIN cte2 ON cte1.room_type = cte2.room_type;