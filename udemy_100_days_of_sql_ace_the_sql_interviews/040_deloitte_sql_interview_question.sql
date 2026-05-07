USE sql_challenges;

DROP TABLE IF EXISTS brands;

CREATE TABLE brands (
	category VARCHAR(20),
	brand_name VARCHAR(20)
);

INSERT INTO brands(category, brand_name)
VALUES
	('chocolates', '5-star'),
	(null, 'dairy milk'),
	(null, 'perk'),
	(null, 'eclair'),
	('Biscuits', 'britannia'),
	(null, 'good day'),
	(null, 'boost');

SELECT * FROM brands;

-- approach #1
WITH cte1 AS (
	SELECT
		*,
		SUM(CASE WHEN category IS NOT NULL THEN 1 ELSE 0 END) OVER(ORDER BY (SELECT NULL) ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS category_id
	FROM brands
)
SELECT
	t1.category,
	cte1.brand_name
FROM cte1
INNER JOIN (
	SELECT
		category_id,
		category
	FROM cte1
	WHERE category IS NOT NULL
) AS t1
ON cte1.category_id = t1.category_id;


-- approach #2
WITH cte1 AS (
	SELECT
		*,
		ROW_NUMBER() OVER(ORDER BY (SELECT NULL)) AS row_num
	FROM brands
),
cte2 AS (
	SELECT
		*,
		LEAD(row_num - 1, 1, NULL) OVER(ORDER BY row_num ASC) AS end_row_num
	FROM cte1
	WHERE category IS NOT NULL
)
SELECT
	cte2.category,
	cte1.brand_name
FROM cte1
INNER JOIN cte2
ON cte1.row_num >= cte2.row_num AND (cte1.row_num <= cte2.end_row_num OR cte2.end_row_num IS NULL);

-- approach #3
WITH cte1 AS (
	SELECT
		*,
		ROW_NUMBER() OVER(ORDER BY (SELECT NULL)) AS row_num
	FROM brands
),
cte2 AS (
	SELECT *
	FROM cte1
	WHERE category IS NOT NULL
),
cte3 AS (
	SELECT
		cte1.row_num,
		cte1.brand_name,
		MAX(cte2.row_num) AS row_num_to_match_with
	FROM cte2
	INNER JOIN cte1
	ON cte2.row_num <= cte1.row_num
	GROUP BY cte1.row_num, cte1.brand_name 
)
SELECT
	cte2.category,
	cte3.brand_name
FROM cte3
INNER JOIN cte2
ON cte3.row_num_to_match_with = cte2.row_num;