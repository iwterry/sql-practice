USE sql_challenges;


DROP TABLE IF EXISTS movie_orders;
DROP TABLE IF EXISTS dvd_shipments;

CREATE TABLE movie_orders (
  order_id INT,
  movie_id INT,
  center_id INT
);

CREATE TABLE dvd_shipments (
  order_id INT,
  shipped_movie_id INT
);

INSERT INTO movie_orders VALUES
(1, 101, 1),
(2, 102, 1),
(3, 103, 2),
(4, 104, 2),
(5, 105, 2);

INSERT INTO dvd_shipments VALUES
(1, 101),
(2, 999),
(3, 103),
(4, 888),
(5, 777);

SELECT * FROM movie_orders;
SELECT * FROM dvd_shipments;

SELECT
	center_id,
	total_orders,
	mismatches,
	FORMAT(mismatch_rate, 'F2') AS mismatch_rate
FROM (
	SELECT
		mo.center_id,
		COUNT(*) AS total_orders,
		COUNT(CASE WHEN mo.movie_id <> ds.shipped_movie_id THEN 1 END) AS mismatches,
		(COUNT(CASE WHEN mo.movie_id <> ds.shipped_movie_id THEN 1 END) * 1.0) / COUNT(*) AS mismatch_rate
	FROM movie_orders AS mo
	LEFT JOIN dvd_shipments AS ds
	ON mo.order_id = ds.order_id
	GROUP BY mo.center_id
) AS t1;