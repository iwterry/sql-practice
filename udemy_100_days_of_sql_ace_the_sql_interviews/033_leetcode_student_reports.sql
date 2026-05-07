USE sql_challenges;

DROP TABLE IF EXISTS players_location;

CREATE TABLE players_location (
	"name" VARCHAR(20),
	city VARCHAR(20)
);

INSERT INTO players_location("name", city)
VALUES
	('Sachin', 'Mumbai'),
	('Virat', 'Delhi'),
	('Rahul', 'Bangalore'),
	('Rohit', 'Mumbai'),
	('Mayank', 'Bangalore');

SELECT * FROM players_location;

-- approach #1
WITH cte1 AS (
	SELECT
		ROW_NUMBER() OVER(ORDER BY "name" ASC) AS row_num,
		"name" AS Bangalore
	FROM players_location
	WHERE city = 'Bangalore'
),
cte2 AS (
	SELECT
		ROW_NUMBER() OVER(ORDER BY "name" ASC) AS row_num,
		"name" AS Mumbai
	FROM players_location
	WHERE city = 'Mumbai'
),
cte3 AS (
	SELECT
		ROW_NUMBER() OVER(ORDER BY "name" ASC) AS row_num,
		"name" AS Delhi
	FROM players_location
	WHERE city = 'Delhi'
),
cte4 AS (
	SELECT row_num FROM cte1
	UNION
	SELECT row_num FROM cte2
	UNION
	SELECT row_num FROM cte3
) 
SELECT
	cte1.Bangalore,
	cte2.Mumbai,
	cte3.Delhi
FROM cte4
LEFT JOIN cte1
ON cte4.row_num = cte1.row_num
LEFT JOIN cte2
ON cte4.row_num = cte2.row_num
LEFT JOIN cte3
ON cte4.row_num = cte3.row_num;


-- approach #2
WITH cte1 AS (
	SELECT
		*,
		ROW_NUMBER() OVER(PARTITION BY city ORDER BY "name" ASC) AS row_num
	FROM players_location
),
cte2 AS (
	SELECT 
		1 AS row_num,
		(SELECT MAX(row_num) FROM cte1) AS max_row_num

	UNION ALL

	SELECT
		row_num + 1 AS row_num,
		max_row_num
	FROM cte2
	WHERE row_num < max_row_num
),
cte3 AS (
	SELECT row_num, "name" AS Bangalore
	FROM cte1
	WHERE city = 'Bangalore'
),
cte4 AS (
	SELECT row_num, "name" AS Mumbai
	FROM cte1
	WHERE city = 'Mumbai'
),
cte5 AS (
	SELECT row_num, "name" AS Delhi
	FROM cte1
	WHERE city = 'Delhi'
)
SELECT
	cte3.Bangalore,
	cte4.Mumbai,
	cte5.Delhi
FROM cte2
LEFT JOIN cte3
ON cte2.row_num = cte3.row_num
LEFT JOIN cte4
ON cte2.row_num = cte4.row_num
LEFT JOIN cte5
ON cte2.row_num = cte5.row_num;



-- approach #3
SELECT
	MAX(CASE city WHEN 'Bangalore' THEN "name" END) AS Bangalore, -- MIN or MAX will work here, as there is only one name for a particular row number and city
	MAX(CASE city WHEN 'Mumbai' THEN "name" END) AS Mumbai, -- MIN or MAX will work here, as there is only one name for a particular row number and city
	MAX(CASE city WHEN 'Delhi' THEN "name" END) AS Delhi  -- MIN or MAX will work here, as there is only one name for a particular row number and city
FROM (
	SELECT
		*,
		ROW_NUMBER() OVER(PARTITION BY city ORDER BY "name" ASC) AS row_num
	FROM players_location
) AS t1
GROUP BY row_num;

-- approach #4
SELECT
	row_num,
	Bangalore,
	Mumbai,
	Delhi
FROM (
	SELECT
		city,
		"name",
		ROW_NUMBER() OVER(PARTITION BY city ORDER BY "name" ASC) AS row_num
	FROM players_location
) AS t1
PIVOT (
	MAX("name") FOR city IN ("Bangalore", "Mumbai", "Delhi")
) AS p;