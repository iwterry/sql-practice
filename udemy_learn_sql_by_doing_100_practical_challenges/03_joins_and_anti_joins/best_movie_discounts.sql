USE sql_challenges;


DROP TABLE IF EXISTS movies;
DROP TABLE IF EXISTS offers;

CREATE TABLE movies (
  movie_id INT,
  movie_name VARCHAR(100),
  base_price INT
);

CREATE TABLE offers (
  offer_id INT,
  offer_name VARCHAR(100),
  min_price INT,
  discount_pct INT
);

INSERT INTO movies VALUES
(1, 'Avengers: Endgame', 250),
(2, 'Interstellar', 180),
(3, 'Barbie', 150);

INSERT INTO offers VALUES
(1, 'Combo Saver', 200, 15),
(2, 'Weekend Blast', 100, 10),
(3, 'Premium Buff', 150, 20);

SELECT * FROM movies;
SELECT * FROM offers;

WITH cte1 AS (
	SELECT
		m.movie_id,
		m.movie_name,
		m.base_price,
		MAX(o.discount_pct) AS max_discount_pct -- get the maximum discount
	FROM movies AS m
	CROSS JOIN offers AS o
	WHERE m.base_price >= o.min_price 
	--  discount offer is only applicable if the movie�s base price meets or exceeds the offer�s minimum required price.
	GROUP BY m.movie_id, m.movie_name, m.base_price
)
SELECT
	movie_name,
	base_price,
	FORMAT(
		(1 - (max_discount_pct / 100.0)) * base_price,
		'F2'
	) AS best_discounted_price
FROM cte1;
