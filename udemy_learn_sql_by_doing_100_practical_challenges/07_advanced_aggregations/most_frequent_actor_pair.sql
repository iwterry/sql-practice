USE sql_challenges;


DROP TABLE IF EXISTS actors;
DROP TABLE IF EXISTS actor_movies;

CREATE TABLE actors (
  actor_id   INT,
  actor_name VARCHAR(100)
);

CREATE TABLE actor_movies (
  actor_id INT,
  movie_id INT
);

INSERT INTO actors VALUES
(1, 'Tom Hanks'),
(2, 'Meryl Streep'),
(3, 'Leonardo DiCaprio'),
(4, 'Cate Blanchett');

INSERT INTO actor_movies VALUES
(1, 101), (2, 101), (3, 101),
(1, 102), (2, 102),
(1, 103), (3, 103),
(4, 104), (2, 104),
(1, 105), (4, 105);

SELECT * FROM actors;
SELECT * FROM actor_movies;

WITH cte1 AS (
	SELECT
		a.actor_id,
		a.actor_name,
		am.movie_id
	FROM actors AS a
	INNER JOIN actor_movies AS am
	ON a.actor_id = am.actor_id
),
	cte2 AS (
	SELECT
		c1.actor_id AS actor1_id,
		c1.actor_name AS actor1_name,
		c2.actor_id AS actor2_id,
		c2.actor_name AS actor2_name,
		COUNT(*) AS movie_count,
		DENSE_RANK() OVER(ORDER BY COUNT(*) DESC) as rank_by_movie_count
	FROM cte1 AS c1
	INNER JOIN cte1 AS c2
	ON c1.movie_id = c2.movie_id
	WHERE c1.actor_id < c2.actor_id
	GROUP BY c1.actor_id, c1.actor_name, c2.actor_id, c2.actor_name
)
SELECT
	actor1_name,
	actor2_name,
	movie_count
FROM cte2
WHERE rank_by_movie_count = 1;